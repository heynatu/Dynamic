# Ghép các tệp nguồn trong src/ thành một trang duy nhất: minilab.html
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$enc = New-Object System.Text.UTF8Encoding($false)
function Read-Src($name) { [IO.File]::ReadAllText((Join-Path $root "src\$name"), $enc) }
$js = (Read-Src 'pages-a.js') + "`n" + (Read-Src 'pages-b.js') + "`n" + (Read-Src 'pages-c.js') + "`n" + (Read-Src 'app.js')
$html = (Read-Src 'shell.html').Replace('/*CSS*/', (Read-Src 'style.css')).Replace('/*JS*/', $js)
[IO.File]::WriteAllText((Join-Path $root 'minilab.html'), $html, $enc)
$preview = "<!doctype html><html lang=`"vi`"><head><meta charset=`"utf-8`"><meta name=`"viewport`" content=`"width=device-width,initial-scale=1,viewport-fit=cover`"><style>:root{color-scheme:light;padding-top:env(safe-area-inset-top);padding-bottom:env(safe-area-inset-bottom)}body{margin:0}[hidden]{display:none!important}</style></head><body>" + $html + "</body></html>"
[IO.File]::WriteAllText((Join-Path $root 'preview.html'), $preview, $enc)
"Built minilab.html ($([math]::Round($html.Length / 1KB)) KB)"
