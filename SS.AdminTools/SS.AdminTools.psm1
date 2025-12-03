function Get-TopProcessRemote {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$ComputerName,

        [int]$Top = 10
    )

    Invoke-Command -ComputerName $ComputerName -ScriptBlock {
        param($Top)
        Get-Process |
            Sort-Object -Property CPU -Descending |
            Select-Object -First $Top
    } -ArgumentList $Top
}

Export-ModuleMember -Function Get-TopProcessRemote
