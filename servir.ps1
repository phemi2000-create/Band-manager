$root = $PSScriptRoot
$port = 8000
$listener = [System.Net.HttpListener]::new()
$listener.Prefixes.Add("http://localhost:$port/")
$listener.Start()
Write-Output "Mi Banda disponible en http://localhost:$port/  (Ctrl+C para detener)"
try {
    while ($listener.IsListening) {
        $ctx = $listener.GetContext()
        $rel = [Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath.TrimStart('/'))
        if (-not $rel) { $rel = 'index.html' }
        $file = [System.IO.Path]::GetFullPath((Join-Path $root $rel))
        if ($file.StartsWith($root) -and [System.IO.File]::Exists($file)) {
            $bytes = [System.IO.File]::ReadAllBytes($file)
            switch ([System.IO.Path]::GetExtension($file).ToLowerInvariant()) {
                '.html' { $ctx.Response.ContentType = 'text/html; charset=utf-8' }
                '.json' { $ctx.Response.ContentType = 'application/json; charset=utf-8' }
                '.css'  { $ctx.Response.ContentType = 'text/css; charset=utf-8' }
                '.js'   { $ctx.Response.ContentType = 'application/javascript; charset=utf-8' }
                default { $ctx.Response.ContentType = 'application/octet-stream' }
            }
            $ctx.Response.ContentLength64 = $bytes.Length
            $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
        } else {
            $ctx.Response.StatusCode = 404
        }
        $ctx.Response.Close()
    }
} finally {
    $listener.Stop()
    $listener.Close()
}
