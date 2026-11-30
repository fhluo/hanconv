export def 'readme sync' [] {
    let dirs = [
        hanconv
        cli
        py
        py/cli
        go
        wasm
        wasm/pkg
    ]

    # crates.io, npm and PyPI resolve relative links against their crate, package
    # and project pages, so rewrite them to absolute GitHub URLs before copying.
    let readme = (
        open --raw README.md
        | (
            str replace
            --all
            --regex
            '\]\((README(?:\.zh-Hans)?\.md)\)'
            '](https://github.com/fhluo/hanconv/blob/main/$1)'
        )
    )

    $dirs
    | each {|dir| $dir | path join README.md }
    | where { |target| (
        not ($target | path exists)
        or (open --raw $target | decode utf-8) != $readme
    ) }
    | each { |target|
        $readme | save --force $target
        print $"updated ($target)"
    }
    | ignore
}

export def 'license sync' [] {
    let dirs = [
        hanconv
        cli
        py
        py/cli
        go
        wasm
        wasm/pkg
    ]

    let license = open --raw LICENSE | decode utf-8

    $dirs
    | each {|dir| $dir | path join LICENSE }
    | where { |target| (
        not ($target | path exists)
        or (open --raw $target | decode utf-8) != $license
    ) }
    | each { |target|
        $license | save --force $target
        print $"updated ($target)"
    }
    | ignore
}

export def 'doc sync' [...names: string] {
    mut names = $names
    if (names | is-empty) {
        $names = [readme license]
    }

    for name in $names {
        match $name {
            readme => { readme sync }
            license => { license sync }
            _ => { print -e $'unknown document: ($name)' }
        }
    }
}
