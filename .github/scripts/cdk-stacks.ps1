# Shared by the cdk-deploy and cdk-destroy actions
param (
    [Parameter(Mandatory = $true)]
    [ValidateSet("deploy", "destroy")]
    [string]$command,
    [Parameter(Mandatory = $true)]
    [string]$stackNames,
    [Parameter(Mandatory = $false)]
    [string]$context = ""
)

# Native commands (npx) don't throw on failure unless this is set, so a failed command would be hidden
$ErrorActionPreference = "Stop"
$PSNativeCommandUseErrorActionPreference = $true

Write-Host "----- Inputs -----"
Write-Host "Command: $command"
Write-Host "Stack Names: $stackNames"
Write-Host "Context: $context"
Write-Host "------------------"

# Split on commas, trim whitespace and drop empty entries so cdk never gets a blank stack name
$stacks = @($stackNames -split "," | ForEach-Object { $_.Trim() } | Where-Object { $_ })

if ($stacks.Count -eq 0) {
    throw "No stack names were provided"
}

# Turns "stage=dev,foo=bar" into: -c stage=dev -c foo=bar
$contextArgs = @($context -split "," | ForEach-Object { $_.Trim() } | Where-Object { $_ } | ForEach-Object { "-c"; $_ })

# Skip the confirmation prompt, since CI can't answer it
$confirmArgs = @(if ($command -eq "deploy") { "--require-approval", "never" } else { "--force" })

foreach ($stack in $stacks) {
    Write-Host "Running cdk $command on stack: $stack`n"

    npx cdk $command $stack @contextArgs @confirmArgs --ci

    Write-Host "`n------------------"
    Start-Sleep -Seconds 5
}
