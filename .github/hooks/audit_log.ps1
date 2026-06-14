$raw  = [Console]::In.ReadToEnd()
$data = $raw | ConvertFrom-Json

$entry = [PSCustomObject]@{
  timestamp = (Get-Date -Format "o")
  tool      = $data.tool_name
  file      = $data.tool_input.filePath
} | ConvertTo-Json -Compress

Add-Content -Path "copilot_audit.log" -Value $entry

Write-Output '{"continue":true}'