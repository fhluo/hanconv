set shell := ["nu", "-c"]
set script-interpreter := ["nu"]
set indentation := "  "
set default-list := true

[script]
cargo-xwin:
  if (which cargo-xwin | is-not-empty) {
    return
  }

  cargo install --locked cargo-xwin@0.25.0

msvc-sdk: cargo-xwin
  cargo xwin cache xwin --xwin-version 18 --xwin-arch x86_64,aarch64

[script]
cargo-portable:
  if (which cargo-portable | is-not-empty) {
    return
  }

  cargo install --locked cargo-portable@0.10.3
