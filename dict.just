set shell := ["nu", "-c"]
set script-interpreter := ["nu"]
set indentation := "  "
set default-list := true

[script]
update:
  use scripts/dict.nu 'opencc update'
  opencc update
