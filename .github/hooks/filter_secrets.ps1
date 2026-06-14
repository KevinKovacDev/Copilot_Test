$raw    = [Console]::In.ReadToEnd()
$data   = $raw | ConvertFrom-Json
$prompt = $data.prompt

if ($prompt -match "(sk-[a-zA-Z0-9]{20,}|ghp_[a-zA-Z0-9]{36,}|AKIA[A-Z0-9]{16})") {
  [Console]::Error.WriteLine("API-Key im Prompt erkannt. Prompt wurde blockiert.")
  exit 2
}

Write-Output '{"continue":true}'