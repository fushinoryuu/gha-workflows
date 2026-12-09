param (
    [Parameter(Mandatory = $true)]
    [string]$stackNames,
    [Parameter(Mandatory = $true)]
    [string]$awsAccountId,
    [Parameter(Mandatory = $true)]
    [string]$awsRegion,
    [Parameter(Mandatory = $false)]
    [string]$runBootstrap = "false",
    [Parameter(Mandatory = $false)]
    [string]$context = ""
)

# Native commands (npx) don't throw on failure unless this is set, so a failed deploy would be hidden
$ErrorActionPreference = "Stop"
$PSNativeCommandUseErrorActionPreference = $true

Write-Host "----- Inputs -----"
Write-Host "Stack Names: $stackNames"
Write-Host "Account ID: $awsAccountId"
Write-Host "Region: $awsRegion"
Write-Host "Run Bootstrap? $runBootstrap"
Write-Host "Context: $context"
Write-Host "------------------"

# Split on commas, trim whitespace and drop empty entries (an empty name would deploy every stack)
$stacks = @($stackNames -split "," | ForEach-Object { $_.Trim() } | Where-Object { $_ })

if ($stacks.Count -eq 0) {
    throw "No stack names were provided"
}

# Turns "stage=dev,foo=bar" into: -c stage=dev -c foo=bar
$contextArgs = @($context -split "," | ForEach-Object { $_.Trim() } | Where-Object { $_ } | ForEach-Object { "-c"; $_ })

if ($runBootstrap -eq "true") {
    Write-Host "Running bootstrap..."
    npx cdk bootstrap "aws://$awsAccountId/$awsRegion"
}

foreach ($stack in $stacks) {
    Write-Host "Deploying stack: $stack`n"

    npx cdk deploy $stack @contextArgs --require-approval never --ci

    Write-Host "`n------------------"
    Start-Sleep -Seconds 5
}
