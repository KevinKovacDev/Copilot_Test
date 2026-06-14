$raw  = [Console]::In.ReadToEnd()
$data = $raw | ConvertFrom-Json
$tool = $data.tool_name
$cmd  = $data.tool_input.command

if (($tool -eq "runInTerminal" -or $tool -eq "run_in_terminal") -and $cmd -match "(uv|pip)") {
  Write-Output '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"Package-Installation nicht erlaubt."}}'
  exit 0
}
Write-Output '{"continue":true}'