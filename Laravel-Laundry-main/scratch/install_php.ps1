$tempZip = "$env:TEMP\php-8.3.12.zip"
$destDir = "C:\laragon\bin\php\php-8.3.12"

if (-not (Test-Path $destDir)) {
    New-Item -ItemType Directory -Path $destDir | Out-Null
}

Write-Host "Downloading PHP 8.3.12 (Thread Safe) from official PHP servers..."
curl.exe -L "https://windows.php.net/downloads/releases/archives/php-8.3.12-Win32-vs16-x64.zip" -o $tempZip

Write-Host "Extracting ZIP contents to Laragon php directory..."
Expand-Archive -Path $tempZip -DestinationPath $destDir -Force

if (Test-Path $tempZip) {
    Remove-Item -Path $tempZip
}

Write-Host "Successfully installed PHP 8.3.12 into $destDir!"
