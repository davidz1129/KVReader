param(
    [Parameter(Mandatory=$true)]
    [string]$vaultName
)

$ErrorActionPreference = 'Stop'

Write-Host "You need make sure run Connect-AzAccount command before run this. And you have access right for $vaultName."

$fileName = Read-Host "Enter the import json file name"
$fileContent = Get-Content -Path "$PSScriptRoot\$fileName" -Raw

Write-Host "========================================================================================"
Write-Host "Import secrets values of Key vault ($vaultName) from file $fileName"
Write-Host "* If Secret name already exists, we will create a new version with new Secret value."
Write-Host "* If Secret name has been deleted (soft), you need purge or recover the Secret name at Azure portal. Otherwise system can't set the same Secret name."
Write-Host "========================================================================================"
Write-Host "========================================================================================"

$confirmation = Read-Host "Are you sure you want to proceed? (y/n)"

if ($confirmation -eq "y") {
    
    if ($fileContent -eq $null)
    {
        Write-Host "No file content. Operation cancelled."
        exit
    }
    else
    {
        $jsonObject = ConvertFrom-Json $fileContent

        $counter = 0

        foreach ($key in $jsonObject.PSObject.Properties.Name) {

            try
            {
                Write-Host "========================================================================================"
                Write-Host "Secret name : $key"
                Write-Host "Secret value : $($jsonObject.$($key))"
                $secretvalue = ConvertTo-SecureString $($jsonObject.$($key)) -AsPlainText -Force
                $secret = Set-AzKeyVaultSecret -VaultName $vaultName -Name $key -SecretValue $secretvalue
                $counter++
            }
            catch
            {
                $_
                Write-Host "Failed import secret. Operation cancelled."
                Write-Host "========================================================================================"
                Write-Host "Imported total number of secret : $counter"
                Write-Host "========================================================================================"
                exit
            }
        }

        Write-Host "========================================================================================"
        Write-Host "Imported total number of secret : $counter"
        Write-Host "========================================================================================"
    }
}
else 
{
    Write-Host "Operation cancelled."
}

Remove-Variable -Name * -ErrorAction SilentlyContinue