export def 'opencc update' [
    --ref: string #Git reference
] {
    let core = http https://api.github.com/rate_limit | get resources.core
    if ($core.remaining == 0) {
        let reset = (
            $core.reset
            | into datetime -f '%s'
            | date to-timezone local
            | format date '%Y-%m-%d %H:%M:%S'
        )

        print -e $'(ansi red)OpenCC dictionary update skipped: GitHub API rate limit exhausted; resets at ($reset)(ansi reset)'
        return
    }

    let dirs = [
        hanconv/data/opencc
        go/dict/data
    ]
    mkdir ...$dirs

    mut url = 'https://api.github.com/repos/byvoid/opencc/contents/data/dictionary'
    if ($ref | is-not-empty) {
        $url = (
            $url
            | url parse
            | update params { ref: $ref }
            | url join
        )
    }

    let files = (
        http get $url
        | where name ends-with .txt
        | select name download_url
    )
    let total = $files | length

    for item in ($files | enumerate) {
        let i = $item.index
        let file = $item.item
        let content = http get $file.download_url

        print $"(ansi cyan)[($i + 1)/($total)](ansi reset) Downloading (ansi yellow)($file.name)(ansi reset)"

        for dir in $dirs {
            $content | save -f $"($dir)/($file.name)"
        }
    }
}

def 'pinyin characters' [
    --ref: string = 'master' #Git reference
] {
    $'https://raw.githubusercontent.com/mozillazg/pinyin-data/($ref)/pinyin.txt'
}

def 'pinyin phrases' [
    --ref: string = 'master' #Git reference
] {
    $'https://raw.githubusercontent.com/mozillazg/phrase-pinyin-data/($ref)/large_pinyin.txt'
}

export def 'pinyin characters update' [
    --ref: string = 'master' #Git reference
    ...dirs: string
] {
    let url = pinyin characters --ref=$ref
    for dir in $dirs {
        let filename = $dir | path join characters.txt
        http get $url | save -f $filename
    }
}

export def 'pinyin phrases update' [
    --ref: string = 'master' #Git reference
    ...dirs: string
] {
    let url = pinyin phrases --ref=$ref
    for dir in $dirs {
        let filename = $dir | path join phrases.txt
        http get $url | save -f $filename
    }
}

export def 'pinyin update' [] {
    let dirs = [
        hanconv/data/pinyin
    ]
    mkdir ...$dirs

    pinyin characters update ...$dirs
    pinyin phrases update ...$dirs
}

export def 'dictionaries update' [...names: string] {
    mut names = $names
    if (names | is-empty) {
        $names = [opencc pinyin]
    }

    for name in $names {
        match $name {
            opencc => { opencc update }
            pinyin => { pinyin update }
            _ => { print -e $'unknown dictionary: ($name)' }
        }
    }
}
