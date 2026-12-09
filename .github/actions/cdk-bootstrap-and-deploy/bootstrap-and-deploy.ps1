param (
    [Parameter(Mandatory = $true)]
    [string]$stackNames,
    [Parameter(Mandatory = $true)]
    [string]$awsAccountId,
    [Parameter(Mandatory = $true)]
    [string]$awsRegion,
    [Parameter(Mandatory = $false)]
    [string]$runBootstrap = "false"
)

Write-Host "----- Inputs -----"
Write-Host "Stack Names: $stackNames"
Write-Host "Account ID: $awsAccountId"
Write-Host "Region: $awsRegion"
Write-Host "Run Bootstrap? $runBootstrap"
Write-Host "------------------"


if ($runBootstrap -eq "true") {
    Write-Host "Running bootstrap..."
    npx cdk bootstrap "aws://$awsAccountId/$awsRegion"
}

# Split on commas, trim whitespace and drop empty entries (an empty name would deploy every stack)
$stacks = @($stackNames -split "," | ForEach-Object { $_.Trim() } | Where-Object { $_ })

if ($stacks.Count -eq 0) {
    throw "No stack names were provided"
}

foreach ($stack in $stacks) {
    Write-Host "Deploying stack: $stack`n"

    npx cdk deploy $stack --require-approval never --ci

    Write-Host "`n------------------"
    Start-Sleep -Seconds 5
}
