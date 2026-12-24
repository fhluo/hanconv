# Same resolution as cargo-xwin itself: XWIN_CACHE_DIR when set, otherwise the
# platform cache directory (dirs::cache_dir) joined with "cargo-xwin".
xwin-cache := env("XWIN_CACHE_DIR", join(cache_directory(), "cargo-xwin"))
msvc-sdk := env("CARGO_PORTABLE_MSVC_SDK", join(xwin-cache, "xwin"))
