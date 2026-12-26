//! Where a login is kept.
#[cfg(not(target_arch = "wasm32"))]
pub use native::Storage;
#[cfg(target_arch = "wasm32")]
pub use crate::browser_storage::Storage;

#[cfg(not(target_arch = "wasm32"))]
mod native {
    use crate::api::error::{Result, WaException};
    use std::path::{Path, PathBuf};
    use whatsapp_rust::prelude::SqliteStore;

    #[derive(Clone)]
    pub struct Storage {
        path: PathBuf,
    }

    fn beside(path: &Path, suffix: &str) -> PathBuf {
        let mut name = path.as_os_str().to_owned();
        name.push(suffix);
        name.into()
    }

    impl Storage {
        pub async fn open(path: &str) -> Result<Self> {
            let path = PathBuf::from(path);
            if path.as_os_str().is_empty() {
                return Err(WaException::invalid("storage must be a file path"));
            }
            if let Some(folder) = path.parent().filter(|f| !f.as_os_str().is_empty()) {
                std::fs::create_dir_all(folder)?;
            }
            // The last login ended, but its database was still open then.
            let marker = beside(&path, "-logged-out");
            if marker.exists() {
                for suffix in ["", "-wal", "-shm", "-journal"] {
                    match std::fs::remove_file(beside(&path, suffix)) {
                        Err(error) if error.kind() != std::io::ErrorKind::NotFound => return Err(error.into()),
                        _ => {}
                    }
                }
                std::fs::remove_file(marker)?;
            }
            Ok(Self { path })
        }

        pub async fn store(&self) -> Result<SqliteStore> {
            let path = self.path.to_str().ok_or_else(|| WaException::invalid("storage must be a UTF-8 path"))?;
            let store = SqliteStore::open(path).await?;
            #[cfg(unix)]
            {
                use std::os::unix::fs::PermissionsExt as _;
                // The database holds the keys of the account. Some file systems have no permissions.
                let _ = std::fs::set_permissions(&self.path, std::fs::Permissions::from_mode(0o600));
            }
            Ok(store)
        }

        /// Makes the next [`Storage::open`] start fresh.
        pub async fn forget(&self) -> Result<()> {
            Ok(std::fs::write(beside(&self.path, "-logged-out"), "")?)
        }

        pub async fn close(&self) -> Result<()> {
            Ok(())
        }
    }
}
