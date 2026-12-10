function IsStringEmpty {
    param(
        [Parameter(Mandatory = $true)]
        [string]$givenString
    )

    if ([string]::IsNullOrEmpty($givenString) -or [string]::IsNullOrWhiteSpace($givenString)) {
        return $true
    }
    
    return $false
}