# Lists files larger than 150 MB in the repository
$limit = 150MB
Write-Host "Scanning for files > $($limit/1MB) MB..."
$big = Get-ChildItem -Recurse -File | Where-Object { $_.Length -gt $limit } | Select-Object FullName, @{Name='SizeMB';Expression={"{0:N2}" -f ($_.Length/1MB)}}
if ($big.Count -gt 0) {
    $big | Format-Table -AutoSize
    exit 1
} else {
    Write-Host "No files larger than $($limit/1MB) MB found."
}
