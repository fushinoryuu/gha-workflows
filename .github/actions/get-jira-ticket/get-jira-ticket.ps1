Import-Module $PSScriptRoot/../scripts/string-utils.psm1
    
param (
    [Parameter(Mandatory = $true)]
    [string]$saveJitaTicketToEnv
)

$githubHeadRef = $env:GITHUB_HEAD_REF
$githubRef = $env:GITHUB_REF

Write-Host "----- Inputs -----"
Write-Host "Save Jira ticket as env variable? $saveJitaTicketToEnv"
Write-Host "Head Ref: $githubHeadRef"
Write-Host "Ref: $githubRef"
Write-Host "------------------"

if ( IsStringEmpty -givenString $githubHeadRef -eq $true) {
    $branchName = $githubRef
} else {
    $branchName = $githubHeadRef
}

$branchName = $branchName -replace 'refs/heads/', ''

Write-Host "Branch Name: $branchName"

if ($branchName.StartsWith("dependabot/")) {
    Write-Host "Dependabot branch!"
    $stream = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes($branchName))
    $hash = (Get-FileHash -InputStream $stream -Algorithm SHA256).Hash
    $jiraTicket = "BOT-" + $hash.Substring(0, 4)
} else {
    switch ($branchName) {
        "main" { $jiraTicket = "MAIN" }
        "master" { $jiraTicket = "MASTER" }
        default { $jiraTicket = $branchName | Select-String -Pattern '[a-zA-Z]+-[0-9]+' | ForEach-Object { $_.Matches.Groups[0].Value } }
    }
}

if ( IsStringEmpty -givenString $jiraTicket -eq $true) {
    Write-Error "Jira ticket not found"
    exit 1
}

Write-Host "Jira Ticket: $jiraTicket"

if ($saveJitaTicketToEnv -eq "true") {
    Write-Output "JIRA_TICKET=$jiraTicket" | Out-File -FilePath $env:GITHUB_ENV -Encoding UTF8 -Append
    Write-Host "Saved Jira ticket to env"
}