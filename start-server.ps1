# Simple static file server for PowerShell (works with Windows PowerShell 5.1)
# Run this in the project folder:
# .\start-server.ps1
# Then open http://localhost:8000 in your browser

$prefix = "http://localhost:8000/"
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add($prefix)
try {
    $listener.Start()
} catch {
    Write-Error "Failed to start HttpListener. If you see an access error, try running PowerShell as Administrator or change the port.";
    exit 1
}
Write-Host "Serving $PWD at $prefix"

while ($true) {
    $context = $listener.GetContext()
    $request = $context.Request
    $response = $context.Response

    $urlPath = $request.Url.AbsolutePath
    if ($urlPath -eq "/") { $filePath = Join-Path $PWD "index.html" } else { $filePath = Join-Path $PWD ($urlPath.TrimStart("/")) }

    if (Test-Path $filePath) {
        try {
            $bytes = [System.IO.File]::ReadAllBytes($filePath)
            $ext = [System.IO.Path]::GetExtension($filePath).ToLower()
            switch ($ext) {
                ".html" { $response.ContentType = "text/html" }
                ".css"  { $response.ContentType = "text/css" }
                ".js"   { $response.ContentType = "application/javascript" }
                ".json" { $response.ContentType = "application/json" }
                ".png"  { $response.ContentType = "image/png" }
                ".jpg"  { $response.ContentType = "image/jpeg" }
                ".jpeg" { $response.ContentType = "image/jpeg" }
                ".gif"  { $response.ContentType = "image/gif" }
                default  { $response.ContentType = "application/octet-stream" }
            }
            $response.ContentLength64 = $bytes.Length
            $response.OutputStream.Write($bytes,0,$bytes.Length)
            $response.StatusCode = 200
        } catch {
            $response.StatusCode = 500
            $msg = "500 Internal Server Error"
            $buf = [System.Text.Encoding]::UTF8.GetBytes($msg)
            $response.ContentType = "text/plain"
            $response.ContentLength64 = $buf.Length
            $response.OutputStream.Write($buf,0,$buf.Length)
        }
    } else {
        $message = "404 Not Found"
        $buffer = [System.Text.Encoding]::UTF8.GetBytes($message)
        $response.ContentType = "text/plain"
        $response.ContentLength64 = $buffer.Length
        $response.OutputStream.Write($buffer,0,$buffer.Length)
        $response.StatusCode = 404
    }
    $response.OutputStream.Close()
}
