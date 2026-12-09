param (
    [Parameter(Mandatory = $true)]
    [string]$stackNames,
    [Parameter(Mandatory = $true)]
    [string]$awsAccountId,
    [Parameter(Mandatory = $true)]
    [string]$awsRegion,
    [Parameter(Mandatory = $true)]
    [string]$runBootstrap
)

#Print inputs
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

$stackNames.Split(",") | ForEach-Object {
    Write-Host "Deploying stack: $_`n"

    npx cdk deploy $_

   Write-Host "`n------------------"
   Start-Sleep -Seconds 5
}