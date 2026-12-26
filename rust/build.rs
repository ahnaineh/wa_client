//! What the apps that carry this library ask of it, per system.
fn main() {
    println!("cargo:rerun-if-changed=build.rs");
    match std::env::var("CARGO_CFG_TARGET_OS").as_deref() {
        // Google Play asks for 16 KB pages, which older kits do not use on their own.
        Ok("android") => println!("cargo:rustc-cdylib-link-arg=-Wl,-z,max-page-size=16384"),
        // Flutter writes a longer name into the finished library.
        Ok("macos" | "ios") => println!("cargo:rustc-cdylib-link-arg=-Wl,-headerpad_max_install_names"),
        _ => {}
    }
}
