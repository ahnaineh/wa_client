//! Tells Dart where the library was loaded from, so that the bridge can open it too.
use std::ffi::c_char;

/// The path of this library as UTF-8, or null.
#[unsafe(no_mangle)]
pub extern "C" fn wa_client_library_path() -> *const c_char {
    static PATH: std::sync::OnceLock<Option<std::ffi::CString>> = std::sync::OnceLock::new();
    PATH.get_or_init(find).as_ref().map_or(std::ptr::null(), |path| path.as_ptr())
}

#[cfg(unix)]
fn find() -> Option<std::ffi::CString> {
    let mut info: libc::Dl_info = unsafe { std::mem::zeroed() };
    // SAFETY: the address is inside this library, and `info` outlives the call.
    let found = unsafe { libc::dladdr(wa_client_library_path as *const _, &mut info) };
    if found == 0 || info.dli_fname.is_null() {
        return None;
    }
    // SAFETY: the loader returned a C string.
    Some(unsafe { std::ffi::CStr::from_ptr(info.dli_fname) }.to_owned())
}

#[cfg(windows)]
fn find() -> Option<std::ffi::CString> {
    use windows_sys::Win32::System::LibraryLoader::*;
    let mut module = std::ptr::null_mut();
    let mut path = vec![0u16; 32768];
    // SAFETY: the address is inside this library, and the buffer is as long as stated.
    let length = unsafe {
        let flags = GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS | GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT;
        if GetModuleHandleExW(flags, wa_client_library_path as *const u16, &mut module) == 0 {
            return None;
        }
        GetModuleFileNameW(module, path.as_mut_ptr(), path.len() as u32)
    };
    if length == 0 || length as usize >= path.len() {
        return None;
    }
    std::ffi::CString::new(String::from_utf16(&path[..length as usize]).ok()?).ok()
}
