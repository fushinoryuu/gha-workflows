function IsStringEmpty {
    param(
        [Parameter(Mandatory = $true)]
        [AllowEmptyString()]
        [string]$givenString
    )

    if ([string]::IsNullOrEmpty($givenString) -or [string]::IsNullOrWhiteSpace($givenString)) {
        return $true
    }

    return $false
}

function GetStringHash {
    param(
        [Parameter(Mandatory = $true)]
        [string]$givenString
    )

    $stream = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes($givenString))
    
    return (Get-FileHash -InputStream $stream -Algorithm SHA256).Hash
}