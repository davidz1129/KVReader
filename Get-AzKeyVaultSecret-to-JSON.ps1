param(
    [Parameter(Mandatory=$true)]
    [string]$vaultName
)

$ErrorActionPreference = 'Stop'

$prefix = Read-Host "Enter the KeyVault Secret Prefix(Scope) value (leave as empty then we will get all Secrets)"

Write-Host "You need make sure run Connect-AzAccount command before run this."
Write-Host "Exporting secrets values of Key vault ($vaultName) to file $vaultName.json"
if ([string]::IsNullOrEmpty($prefix))
{
    Write-Host "Export all secrets."
}
else
{
    Write-Host "Export secret name prefix start with $prefix-"
}

$y = "$vaultName.json"

$secret = Get-AzKeyVaultSecret -VaultName $vaultName
$secretnames = $secret.Name
$Target = @()
$result = New-Object -TypeName PSObject
foreach($em in $secretnames)
{
    if ([string]::IsNullOrEmpty($prefix))
    {
         $Target = Get-AzKeyVaultSecret -VaultName $vaultName -Name $em

         $x = Get-AzKeyVaultSecret -VaultName $vaultName -AsPlainText -Name $em

         $result | Add-Member -Type NoteProperty -Name $Target.Name -Value $x
    }
    else
    {
        if ($em.StartsWith("$prefix" + "-"))
        {
            $Target = Get-AzKeyVaultSecret -VaultName $vaultName -Name $em

            $x = Get-AzKeyVaultSecret -VaultName $vaultName -AsPlainText -Name $em

            $result | Add-Member -Type NoteProperty -Name $Target.Name -Value $x
        }
    }
}
$result | ConvertTo-Json | Set-Content $y

