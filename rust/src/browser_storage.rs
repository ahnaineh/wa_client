//! Keeps the database in IndexedDB.
//!
//! SQLite works on files in memory. Right after a commit the blocks that changed
//! go to IndexedDB in one transaction, so what is stored is always the state after
//! some commit, at most a few milliseconds old.
//!
//! The engine never waits for that inside a commit: it may stop polling a task that
//! holds the only connection, and would then wait for itself.
use crate::api::error::{Result, WaErrorKind, WaException};
use crate::engine::OneThread;
use futures::channel::oneshot;
use js_sys::{Array, Function, Object, Promise, Reflect, Uint8Array};
use sqlite_wasm_rs::WasmOsCallback;
use sqlite_wasm_rs::vfs::*;
use std::cell::{Cell, RefCell};
use std::collections::{BTreeMap, BTreeSet};
use std::rc::Rc;
use std::sync::Arc;
use wacore::store::error::StoreError;
use wasm_bindgen::{JsCast, prelude::*};
use web_sys::{IdbDatabase, IdbKeyRange, IdbObjectStore, IdbOpenDbRequest, IdbRequest, IdbTransaction, IdbTransactionMode};
use whatsapp_rust::prelude::SqliteStore;
use whatsapp_rust::store::{SqliteDatabase, SqliteDatabaseConfig};
use whatsapp_rust::wacore;

/// How much IndexedDB stores under one key.
const BLOCK: usize = 16 * 1024;
const BLOCKS: &str = "blocks";
const SIZE: &str = "size";

/// A file in memory that remembers what changed.
struct File {
    data: MemChunksFile,
    changed: BTreeSet<u32>,
}

impl File {
    fn new() -> Self {
        Self { data: MemChunksFile::new(4096), changed: BTreeSet::new() }
    }

    fn mark(&mut self, from: u64, to: u64) {
        self.changed.extend((from / BLOCK as u64) as u32..to.div_ceil(BLOCK as u64) as u32);
    }
}

type Files = Rc<RefCell<BTreeMap<String, Rc<RefCell<File>>>>>;

struct Handle(Rc<RefCell<File>>);

impl VfsFile for Handle {
    fn read(&mut self, buf: &mut [u8], offset: u64) -> VfsResult<usize> {
        self.0.borrow_mut().data.read(buf, offset)
    }
    fn write(&mut self, buf: &[u8], offset: u64) -> VfsResult<()> {
        let mut file = self.0.borrow_mut();
        // A write past the end also fills the gap.
        let from = offset.min(file.data.size()?);
        file.data.write(buf, offset)?;
        file.mark(from, offset + buf.len() as u64);
        Ok(())
    }
    fn truncate(&mut self, size: u64) -> VfsResult<()> {
        let mut file = self.0.borrow_mut();
        file.data.truncate(size)?;
        // Even at a block's edge, so that the new size is stored.
        file.mark(size.saturating_sub(1), size.max(1));
        Ok(())
    }
    fn sync(&mut self, _: SyncOptions) -> VfsResult<()> {
        Ok(())
    }
    // One connection per database, on one thread.
    fn lock(&mut self, _: LockLevel) -> VfsResult<()> {
        Ok(())
    }
    fn unlock(&mut self, _: LockLevel) -> VfsResult<()> {
        Ok(())
    }
    fn check_reserved_lock(&self) -> VfsResult<bool> {
        Ok(false)
    }
    fn size(&self) -> VfsResult<u64> {
        self.0.borrow().data.size()
    }
}

struct Store;

impl VfsStore for Store {
    type File = Handle;
    type AppData = Files;

    fn open_file(files: &Files, request: OpenRequest<'_>) -> VfsResult<OpenedFile<Handle>> {
        let options = request.options;
        let cannot = |why: &'static str| Err(VfsError::new(VfsErrorCode::CantOpen, why.into()));
        let file = match request.filename {
            None => Rc::new(RefCell::new(File::new())),
            Some(name) => {
                let mut files = files.borrow_mut();
                match files.get(name.path()) {
                    Some(_) if options.exclusive() => return cannot("file already exists"),
                    Some(file) => file.clone(),
                    None if options.create() => {
                        let file = Rc::new(RefCell::new(File::new()));
                        files.insert(name.path().into(), file.clone());
                        file
                    }
                    None => return cannot("file not found"),
                }
            }
        };
        Ok(OpenedFile { file: Handle(file), access: options.access() })
    }

    fn close_file(files: &Files, name: Option<&str>, file: Handle, options: OpenOptions) -> VfsResult<()> {
        if let Some(name) = name.filter(|_| options.delete_on_close()) {
            let mut files = files.borrow_mut();
            if files.get(name).is_some_and(|current| Rc::ptr_eq(current, &file.0)) {
                files.remove(name);
            }
        }
        Ok(())
    }

    fn access(files: &Files, name: &str, _: AccessMode) -> VfsResult<bool> {
        Ok(files.borrow().contains_key(name))
    }

    fn full_pathname(_: &Files, name: &str) -> VfsResult<String> {
        Ok(name.into())
    }

    fn delete_file(files: &Files, name: &str, _: bool) -> VfsResult<()> {
        match files.borrow_mut().remove(name) {
            Some(_) => Ok(()),
            None => Err(VfsError::new(VfsErrorCode::IoDelete, "file not found".into())),
        }
    }
}

struct Io;
impl SQLiteIoMethods for Io {
    type Store = Store;
}
struct Vfs;
impl SQLiteVfs<Io> for Vfs {
    type Os = WasmOsCallback;
    fn os(_: &Files) -> &WasmOsCallback {
        &WasmOsCallback
    }
}

thread_local! {
    static FILES: RefCell<Option<Files>> = const { RefCell::new(None) };
}

/// Makes SQLite use our files, and returns them.
fn files() -> Result<Files> {
    FILES.with_borrow_mut(|slot| {
        if let Some(files) = slot {
            return Ok(files.clone());
        }
        let files = Files::default();
        // SAFETY: the page has one thread; the registration is leaked, so its resources outlive every use.
        unsafe { register_vfs::<Io, Vfs>("wa_client", files.clone(), true) }?.into_raw();
        *slot = Some(files.clone());
        Ok(files)
    })
}

fn failure(value: JsValue) -> WaException {
    let message = value.dyn_ref::<web_sys::DomException>().map(|e| format!("{}: {}", e.name(), e.message())).unwrap_or_else(|| format!("{value:?}"));
    WaException { kind: WaErrorKind::Other, message: format!("browser storage: {message}"), code: None }
}

fn text(message: &str) -> JsValue {
    JsValue::from_str(message)
}

/// Waits until one of the callbacks fires.
async fn settled(attach: impl FnOnce(&Function, &Function)) -> std::result::Result<(), ()> {
    let (done, outcome) = oneshot::channel();
    let done = Rc::new(Cell::new(Some(done)));
    let callback = |ok: bool| {
        let done = done.clone();
        Closure::<dyn FnMut()>::new(move || {
            if let Some(done) = done.take() {
                let _ = done.send(ok);
            }
        })
    };
    let (good, bad) = (callback(true), callback(false));
    attach(good.as_ref().unchecked_ref(), bad.as_ref().unchecked_ref());
    if outcome.await.unwrap_or(false) { Ok(()) } else { Err(()) }
}

async fn answer(request: &IdbRequest) -> std::result::Result<JsValue, JsValue> {
    let outcome = settled(|good, bad| {
        request.set_onsuccess(Some(good));
        request.set_onerror(Some(bad));
    })
    .await;
    request.set_onsuccess(None);
    request.set_onerror(None);
    match outcome {
        Ok(()) => request.result(),
        Err(()) => Err(request.error().ok().flatten().map_or_else(|| text("the request failed"), Into::into)),
    }
}

async fn finish(transaction: &IdbTransaction) -> std::result::Result<(), JsValue> {
    let outcome = settled(|good, bad| {
        transaction.set_oncomplete(Some(good));
        transaction.set_onabort(Some(bad));
    })
    .await;
    transaction.set_oncomplete(None);
    transaction.set_onabort(None);
    outcome.map_err(|()| transaction.error().map_or_else(|| text("the transaction was aborted"), Into::into))
}

async fn open_database(name: &str) -> std::result::Result<IdbDatabase, JsValue> {
    let factory: web_sys::IdbFactory = Reflect::get(&js_sys::global(), &text("indexedDB"))?.dyn_into().map_err(|_| text("this browser has no IndexedDB here"))?;
    let request: IdbOpenDbRequest = factory.open_with_u32(&format!("wa_client:{name}"), 1)?;
    let upgrade = Closure::<dyn FnMut()>::new({
        let request = request.clone();
        move || {
            if let Ok(db) = request.result().and_then(|db| db.dyn_into::<IdbDatabase>()) {
                let _ = db.create_object_store(BLOCKS);
            }
        }
    });
    request.set_onupgradeneeded(Some(upgrade.as_ref().unchecked_ref()));
    answer(&request).await?.dyn_into()
}

fn blocks(db: &IdbDatabase, mode: IdbTransactionMode) -> std::result::Result<(IdbTransaction, IdbObjectStore), JsValue> {
    let transaction = db.transaction_with_str_and_mode(BLOCKS, mode)?;
    let store = transaction.object_store(BLOCKS)?;
    Ok((transaction, store))
}

/// Takes the lock, giving the page before a reload a moment to let go of it.
async fn lock_soon(name: &str) -> std::result::Result<Option<oneshot::Sender<()>>, WaException> {
    for _ in 0..20 {
        if let Ok(lock) = lock(name).await {
            return Ok(lock);
        }
        gloo_timers::future::sleep(std::time::Duration::from_millis(100)).await;
    }
    lock(name).await
}

/// Holds the login for this tab. `None` if the browser has no locks, as on plain HTTP.
async fn lock(name: &str) -> std::result::Result<Option<oneshot::Sender<()>>, WaException> {
    let global = js_sys::global();
    let Ok(locks) = Reflect::get(&global, &text("navigator")).and_then(|n| Reflect::get(&n, &text("locks"))) else { return Ok(None) };
    let Ok(request) = Reflect::get(&locks, &text("request")).and_then(|r| r.dyn_into::<Function>()) else { return Ok(None) };
    let (granted, answer) = oneshot::channel();
    let (release, released) = oneshot::channel::<()>();
    let on_lock = Closure::once_into_js(move |lock: JsValue| -> JsValue {
        let _ = granted.send(!lock.is_null());
        if lock.is_null() {
            return JsValue::UNDEFINED;
        }
        // The browser keeps the lock until this settles.
        let held = async move {
            let _ = released.await;
            Ok(JsValue::UNDEFINED)
        };
        Promise::from(wasm_bindgen_futures::future_to_promise(held)).into()
    });
    let options = Object::new();
    let _ = Reflect::set(&options, &text("ifAvailable"), &JsValue::TRUE);
    request.call3(&locks, &text(&format!("wa_client:{name}")), &options, &on_lock).map_err(failure)?;
    match answer.await {
        Ok(true) => Ok(Some(release)),
        Ok(false) => Err(WaException::invalid("this storage is in use, perhaps in another tab")),
        Err(_) => Ok(None),
    }
}

struct Inner {
    name: String,
    db: IdbDatabase,
    file: Rc<RefCell<File>>,
    /// Lets one flush run at a time; the ones waiting are then usually done as well.
    flushing: futures::lock::Mutex<()>,
    /// A flush will start soon, and store everything written until then.
    scheduled: Cell<bool>,
    /// Why the last flush failed.
    problem: RefCell<Option<WaException>>,
    forgotten: Cell<bool>,
    lock: RefCell<Option<oneshot::Sender<()>>>,
}

#[derive(Clone)]
pub struct Storage(OneThread<Rc<Inner>>);

impl Storage {
    pub async fn open(name: &str) -> Result<Self> {
        if name.is_empty() {
            return Err(WaException::invalid("storage must be a name"));
        }
        let lock = lock_soon(name).await?;
        let files = files()?;
        let db = open_database(name).await.map_err(failure)?;
        let file = load(&db).await.map_err(failure)?;
        let file = Rc::new(RefCell::new(file));
        files.borrow_mut().insert(name.into(), file.clone());
        let inner = Inner { name: name.into(), db, file, flushing: Default::default(), scheduled: Cell::new(false), problem: RefCell::new(None), forgotten: Cell::new(false), lock: RefCell::new(lock) };
        Ok(Self(OneThread(Rc::new(inner))))
    }

    pub async fn store(&self) -> Result<SqliteStore> {
        let storage = self.clone();
        let config = SqliteDatabaseConfig::default().with_commit_barrier(Arc::new(move || {
            storage.schedule();
            // A failure fails the next commit.
            let problem = storage.0.problem.borrow_mut().take();
            Box::pin(std::future::ready(problem.map_or(Ok(()), |e| Err(StoreError::Io(std::io::Error::other(e.message))))))
        }));
        Ok(SqliteDatabase::open(&self.0.name, config).await?.store(1))
    }

    fn schedule(&self) {
        if self.0.scheduled.replace(true) {
            return;
        }
        let storage = self.clone();
        wasm_bindgen_futures::spawn_local(async move {
            if let Err(error) = storage.flush().await {
                log::error!("{}", error.message);
                *storage.0.problem.borrow_mut() = Some(error);
            }
        });
    }

    /// Returns once everything written so far is in IndexedDB.
    async fn flush(&self) -> Result<()> {
        let inner = &*self.0;
        let _turn = inner.flushing.lock().await;
        inner.scheduled.set(false);
        if inner.forgotten.get() || inner.file.borrow().changed.is_empty() {
            return Ok(());
        }
        let changed = std::mem::take(&mut inner.file.borrow_mut().changed);
        let written = async {
            let transaction = write(&inner.db, &mut inner.file.borrow_mut().data, &changed)?;
            finish(&transaction).await
        };
        written.await.map_err(|error| {
            // For the next attempt.
            inner.file.borrow_mut().changed.extend(changed);
            failure(error)
        })
    }

    /// Makes the next [`Storage::open`] start fresh.
    pub async fn forget(&self) -> Result<()> {
        self.0.forgotten.set(true);
        let _turn = self.0.flushing.lock().await;
        let clear = async {
            let (transaction, store) = blocks(&self.0.db, IdbTransactionMode::Readwrite)?;
            store.clear()?;
            finish(&transaction).await
        };
        clear.await.map_err(failure)?;
        self.release();
        Ok(())
    }

    pub async fn close(&self) -> Result<()> {
        self.flush().await?;
        self.release();
        Ok(())
    }

    fn release(&self) {
        // Dropping the sender releases the lock as well.
        if self.0.lock.borrow_mut().take().is_some() {
            self.0.db.close();
        }
        if let Ok(files) = files() {
            files.borrow_mut().remove(&self.0.name);
        }
    }
}

async fn load(db: &IdbDatabase) -> std::result::Result<File, JsValue> {
    let (_transaction, store) = blocks(db, IdbTransactionMode::Readonly)?;
    let mut file = File::new();
    let (size, keys, values) = (store.get(&text(SIZE))?, store.get_all_keys_with_key(&numbers(0)?)?, store.get_all_with_key(&numbers(0)?)?);
    let (size, keys, values) = futures::join!(answer(&size), answer(&keys), answer(&values));
    let Some(size) = size?.as_f64() else { return Ok(file) };
    let mut buffer = vec![0; BLOCK];
    let problem = |e: VfsError| text(e.message());
    for (key, value) in Array::from(&keys?).iter().zip(Array::from(&values?).iter()) {
        let block: Uint8Array = value.dyn_into()?;
        let length = (block.length() as usize).min(BLOCK);
        block.copy_to(&mut buffer[..length]);
        file.data.write(&buffer[..length], key.as_f64().unwrap_or_default() as u64 * BLOCK as u64).map_err(problem)?;
    }
    if file.data.size().map_err(problem)? != size as u64 {
        return Err(text("the stored login is incomplete"));
    }
    Ok(file)
}

/// The keys of all blocks from `first` on.
fn numbers(first: u32) -> std::result::Result<JsValue, JsValue> {
    Ok(IdbKeyRange::bound(&first.into(), &u32::MAX.into())?.into())
}

fn write(db: &IdbDatabase, data: &mut MemChunksFile, changed: &BTreeSet<u32>) -> std::result::Result<IdbTransaction, JsValue> {
    let problem = |e: VfsError| text(e.message());
    let (transaction, store) = blocks(db, IdbTransactionMode::Readwrite)?;
    let size = data.size().map_err(problem)?;
    let mut buffer = vec![0; BLOCK];
    for &block in changed {
        let read = data.read(&mut buffer, block as u64 * BLOCK as u64).map_err(problem)?;
        if read > 0 {
            store.put_with_key(&Uint8Array::from(&buffer[..read]), &block.into())?;
        }
    }
    // The file may have shrunk.
    store.delete(&numbers(size.div_ceil(BLOCK as u64) as u32)?)?;
    store.put_with_key(&(size as f64).into(), &text(SIZE))?;
    Ok(transaction)
}
