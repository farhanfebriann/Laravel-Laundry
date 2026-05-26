$phpIniPath = "C:\laragon\bin\php\php-8.3.12\php.ini"

if (Test-Path $phpIniPath) {
    Write-Host "Reading php.ini..."
    $content = Get-Content $phpIniPath

    Write-Host "Enabling extensions in php.ini..."
    
    # Enable zip extension
    $content = $content -replace ';extension=zip', 'extension=zip'
    
    # Enable other common Laravel extensions if they are commented out
    $content = $content -replace ';extension=fileinfo', 'extension=fileinfo'
    $content = $content -replace ';extension=gd', 'extension=gd'
    $content = $content -replace ';extension=mbstring', 'extension=mbstring'
    $content = $content -replace ';extension=openssl', 'extension=openssl'
    $content = $content -replace ';extension=pdo_mysql', 'extension=pdo_mysql'
    $content = $content -replace ';extension=curl', 'extension=curl'

    Set-Content -Path $phpIniPath -Value $content
    Write-Host "Successfully enabled required PHP extensions!"
} else {
    Write-Error "php.ini not found at $phpIniPath"
}
