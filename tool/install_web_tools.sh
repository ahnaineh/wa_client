#!/bin/sh -e
# What tool/build_web.sh needs: the browser target, and wasm-bindgen in the version of rust/Cargo.lock.
cd "$(dirname "$0")/../rust"
rustup target add wasm32-unknown-unknown
version=$(grep -A1 '^name = "wasm-bindgen"$' Cargo.lock | sed -n 's/^version = "\(.*\)"$/\1/p')
cargo install --locked --version "$version" wasm-bindgen-cli
