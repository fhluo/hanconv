set shell := ["nu", "-c"]
set script-interpreter := ["nu"]
set indentation := "  "
set default-list := true

[script]
update:
  const mod = '{{justfile_directory()}}' | path join scripts dict.nu
  use $mod 'opencc update'
  opencc update
