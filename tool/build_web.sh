#!/bin/sh -e
# Builds the engine for browsers into web/. Needs the wasm32-unknown-unknown target
# and the wasm-bindgen CLI in the version of rust/Cargo.lock.
cd "$(dirname "$0")/../rust"
export RUSTFLAGS='--cfg getrandom_backend="wasm_js"'
# wasm-bindgen reads a section that stripping would remove.
export CARGO_PROFILE_RELEASE_STRIP=false
cargo build --release --target wasm32-unknown-unknown
wasm-bindgen --target no-modules --no-typescript --remove-name-section --remove-producers-section --out-dir ../web --out-name wa_client_core \
	"${CARGO_TARGET_DIR:-target}/wasm32-unknown-unknown/release/wa_client_core.wasm"
ls -l ../web
