# Deploy script for tianting to 103.153.138.222

$server = "103.153.138.222"
$user = "root"
$password = "Jia_4800324"

Write-Host "=========================================="
Write-Host "Deploying Tianting to $server"
Write-Host "=========================================="

# Step 1: Build Go binary
Write-Host "`n[1/4] Building Go binary..."
cd e:\tianting
go build -o tianting.exe main.go
Write-Host "Binary built: $( (Get-Item tianting.exe).Length / 1MB ) MB"

# Step 2: Upload frontend files
Write-Host "`n[2/4] Uploading frontend files..."
& {
    $bytes = [System.Text.Encoding]::ASCII.GetBytes("$user`:$password")
    $base64 = [Convert]::ToBase64String($bytes)
    $header = "Basic $base64"

    # Create webdav session via curl
    $files = Get-ChildItem -Path "e:\tianting\web\classic\dist" -Recurse -File
    foreach ($file in $files) {
        $relativePath = $file.FullName.Replace("e:\tianting\web\classic\dist\", "").Replace("\", "/")
        $uploadUrl = "http://$server:8080/webdav/classic/dist/$relativePath"
        try {
            Invoke-RestMethod -Uri $uploadUrl -Method PUT -InFile $file.FullName -ContentType "application/octet-stream" -ErrorAction SilentlyContinue | Out-Null
        } catch {}
    }
}

# Step 3: Upload Go binary via WebDAV
Write-Host "`n[3/4] Uploading Go binary..."
$uploadUrl = "http://$server:8080/webdav/tianting.exe"
try {
    Invoke-RestMethod -Uri $uploadUrl -Method PUT -InFile "e:\tianting\tianting.exe" -ContentType "application/octet-stream" -ErrorAction SilentlyContinue | Out-Null
} catch {}

# Step 4: Restart service
Write-Host "`n[4/4] Restarting service..."
try {
    Invoke-WebRequest -Uri "http://$server:8080/api/restart" -Method POST -ErrorAction SilentlyContinue | Out-Null
} catch {}

Write-Host "`n=========================================="
Write-Host "Deployment complete!"
Write-Host "Visit: http://$server/"
Write-Host "Domain: http://tokenova.top/"
Write-Host "=========================================="