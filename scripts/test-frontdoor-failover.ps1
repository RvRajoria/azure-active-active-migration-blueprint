param(
    [Parameter(Mandatory=$true)]
    [string]$FrontDoorEndpoint,
    [int]$Iterations = 5
)

for ($i = 1; $i -le $Iterations; $i++) {
    try {
        $resp = Invoke-WebRequest -Uri $FrontDoorEndpoint -UseBasicParsing -TimeoutSec 10
        Write-Output "[$i/$Iterations] Status: $($resp.StatusCode) | Region Header: $($resp.Headers['X-Azure-Region'])"
    } catch {
        Write-Warning "[$i/$Iterations] Probe failed: $($_.Exception.Message)"
    }
    Start-Sleep -Seconds 2
}
