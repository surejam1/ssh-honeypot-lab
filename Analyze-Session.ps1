param(
    [string]$LogPath = (Join-Path (Join-Path $PSScriptRoot 'demo') 'session-example.txt')
)

$connections = 0
$successfulLogins = 0
$commands = @(
    foreach ($line in (Get-Content -LiteralPath $LogPath -Encoding UTF8 -ErrorAction Stop)) {
        if ($line -match '^\S+\s+\[ssh,[^\]]+\]\s+New connection:') {
            $connections++
        }
        elseif ($line -match '^\S+\s+\[ssh,[^\]]+\]\s+login attempt.*\s+succeeded\s*$') {
            $successfulLogins++
        }
        elseif ($line -match '^\S+\s+\[ssh,[^\]]+\]\s+CMD:\s+(\S.*?)\s*$') {
            $Matches[1]
        }
    }
)

$commandSummary = 'nema'
if ($commands.Count -gt 0) {
    $commandSummary = $commands -join ', '
}

Write-Output "SSH veze: $connections"
Write-Output "Uspjesne prijave: $successfulLogins"
Write-Output "Zabiljezene komande: $commandSummary"
