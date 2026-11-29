set shell := ["nu", "-c"]
set script-interpreter := ["nu"]
set indentation := "  "
set default-list := true

[script]
update *dicts:
  const mod = '{{justfile_directory()}}' | path join scripts dict.nu
  use $mod *
  dictionaries update {{dicts}}
