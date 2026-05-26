$apacheDir = "C:\laragon\bin\apache\httpd-2.4.54-win64-VS16\bin"
$phpDir = "C:\laragon\bin\php\php-8.3.12"

# 1. Backup the old dll in Apache
if (Test-Path "$apacheDir\nghttp2.dll") {
    if (-not (Test-Path "$apacheDir\nghttp2.dll.bak")) {
        Copy-Item -Path "$apacheDir\nghttp2.dll" -Destination "$apacheDir\nghttp2.dll.bak" -Force
        Write-Host "Backed up old Apache nghttp2.dll to nghttp2.dll.bak"
    }
}

# 2. Copy the new dll from PHP to Apache
Copy-Item -Path "$phpDir\nghttp2.dll" -Destination "$apacheDir\nghttp2.dll" -Force
Write-Host "Successfully copied new nghttp2.dll from PHP 8.3.12 to Apache bin!"
