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
