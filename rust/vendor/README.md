# sqlite-storage

A copy of `storages/sqlite-storage` from
[whatsapp-rust](https://github.com/oxidezap/whatsapp-rust) at the revision pinned in
`../Cargo.toml` (MIT, see `sqlite-storage/LICENSE`), with one fix.

**The problem.** All writes go through a semaphore with a single permit. A write holds the
permit across `await`s, so if the task that made it stops polling, everybody else waits. The
engine does that: `Client::await_app_state_key_request` races a request against a
notification, and when the notification wins it makes another storage call while the request
sits there un-polled, holding the permit. Logging in then hung now and then.

**The fix.** `pool::with_permit` takes the permit in a task of its own, and the places
that write (`shared.rs`: `run_on`; `sqlite_store.rs`: `with_semaphore_erased`,
`write_blocking_erased`, `with_retry_erased`) use it. A caller only awaits the result.

The engine's own fix is proposed in [whatsapp-rust#2541](https://github.com/oxidezap/whatsapp-rust/pull/2541).

When moving to a newer engine, copy the crate again and re-apply `sqlite-storage.patch`. If the
engine has fixed this by then, delete this directory and the `[patch]` in `../Cargo.toml`.

# opus

A stand-in for the [opus](https://crates.io/crates/opus) crate with the same interface, on top of
[opus-pure](https://crates.io/crates/opus-pure). The original compiles the C library, which
would need a C toolchain for every platform and does not work in browsers. Only what the engine
uses is there.
