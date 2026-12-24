set shell := ["nu", "-c"]
set script-interpreter := ["nu"]
set indentation := "  "
set default-list := true

[script]
cargo-binstall:
  if (which cargo-binstall | is-not-empty) {
    return
  }

  cargo install --locked cargo-binstall@1.31.0

[script]
cargo-xwin: cargo-binstall
  if (which cargo-xwin | is-not-empty) {
    return
  }

  cargo binstall --locked cargo-xwin@0.25.0 --disable-strategies quick-install

msvc-sdk: cargo-xwin
  cargo xwin cache xwin --xwin-version 18 --xwin-arch x86_64,aarch64

[script]
cargo-portable:
  if (which cargo-portable | is-not-empty) {
    return
  }

  cargo install --locked cargo-portable@0.11.0
