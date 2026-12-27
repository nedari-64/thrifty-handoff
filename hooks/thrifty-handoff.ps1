# Thrifty handoff warning: adds a short reminder for Claude when the session context grows.
# It writes no note itself and exits silently on any problem. Needs PowerShell 7 (pwsh).
$Threshold = 100000   # first warning (tokens): half of a 200k window
$Step = 80000         # spacing of later reminders
try {
    [Console]::OutputEncoding = [Text.Encoding]::UTF8
    $g = [Console]::In.ReadToEnd() | ConvertFrom-Json
    $lines = @(Get-Content -LiteralPath $g.transcript_path -Tail 300 -Encoding utf8)
    $size = 0
    for ($i = $lines.Count - 1; $i -ge 0; $i--) {
        if ($lines[$i] -notmatch '"input_tokens"') { continue }
        $j = $lines[$i] | ConvertFrom-Json -Depth 50
        if ($j.isSidechain -or -not $j.message.usage) { continue }
        $u = $j.message.usage
        $size = [long]$u.input_tokens + [long]$u.cache_read_input_tokens + [long]$u.cache_creation_input_tokens
        break
    }
    $level = if ($size -lt $Threshold) { 0 } else { 1 + [int][math]::Floor(($size - $Threshold) / $Step) }
    $state = Join-Path ([IO.Path]::GetTempPath()) "thrifty-handoff-$($g.session_id).txt"
    $previous = if (Test-Path -LiteralPath $state) { [int](Get-Content -LiteralPath $state -Raw) } else { 0 }
    if ($level -ne $previous) { Set-Content -LiteralPath $state -Value $level }
    if ($level -gt $previous) {
        $k = [math]::Round($size / 1000)
        "THRIFTY HANDOFF WARNING: this session's context is about ${k}k tokens. Follow the thrifty-handoff skill; if the work was already handed off, do not move it again."
    }
} catch { }
exit 0
