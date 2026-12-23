mod setup 'scripts/setup.just'
mod dict 'scripts/dict.just'

mod go

mod app 'app/justfile'
mod cli 'cli/justfile'
mod lib 'hanconv/justfile'

mod py 'py/justfile'
mod wasm 'wasm/justfile'

set shell := ["nu", "-c"]
set script-interpreter := ["nu"]
set indentation := "  "
set default-list := true

build: cli::build app::build

dev: app::dev

update:
  cargo update

[doc("Sync the package READMEs and LICENSE files")]
[script]
sync *docs:
  const mod = '{{justfile_directory()}}' | path join scripts doc.nu
  use $mod *
  doc sync {{docs}}
