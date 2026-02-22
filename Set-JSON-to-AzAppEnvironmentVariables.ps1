# You must run Connect-AzAccount command
# You may need run Set-AzContext -Subscription 'SGFLEET NONPRODUCTION AU'
# Define your resource group name and web app name, sample in below
#$resourceGroupName = SGSSE2AU-SALPACK-RESOURCES
#$webAppName = SGSSE2AU-SALPACK-API-C

Write-Host "================================   VERY IMPORTANT ========================================================"
Write-Host "!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!"
Write-Host "Using Set-AzWebApp with the -AppSettings parameter in Azure PowerShell will replace all existing application settings with the settings provided in the hashtable. It does not simply add or update individual settings; any settings not included in the provided hashtable will be removed."
Write-Host "Therefore, to update specific settings while retaining others, you must first retrieve the existing settings, modify them as needed, and then pass the complete, updated set of settings back to Set-AzWebApp."
Write-Host "=========================================================================================================="

Write-Host "================================   VERY IMPORTANT ========================================================"
Write-Host "!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!"
Write-Host "Using Set-AzWebApp with the -AppSettings parameter in Azure PowerShell will replace all existing application settings with the settings provided in the hashtable. It does not simply add or update individual settings; any settings not included in the provided hashtable will be removed."
Write-Host "Therefore, to update specific settings while retaining others, you must first retrieve the existing settings, modify them as needed, and then pass the complete, updated set of settings back to Set-AzWebApp."
Write-Host "=========================================================================================================="

Write-Host "================================   VERY IMPORTANT ========================================================"
Write-Host "!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!"
Write-Host "Using Set-AzWebApp with the -AppSettings parameter in Azure PowerShell will replace all existing application settings with the settings provided in the hashtable. It does not simply add or update individual settings; any settings not included in the provided hashtable will be removed."
Write-Host "Therefore, to update specific settings while retaining others, you must first retrieve the existing settings, modify them as needed, and then pass the complete, updated set of settings back to Set-AzWebApp."
Write-Host "=========================================================================================================="

Write-Host "================================   VERY IMPORTANT ========================================================"
Write-Host "!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!"
Write-Host "Using Set-AzWebApp with the -AppSettings parameter in Azure PowerShell will replace all existing application settings with the settings provided in the hashtable. It does not simply add or update individual settings; any settings not included in the provided hashtable will be removed."
Write-Host "Therefore, to update specific settings while retaining others, you must first retrieve the existing settings, modify them as needed, and then pass the complete, updated set of settings back to Set-AzWebApp."
Write-Host "=========================================================================================================="

Write-Host "================================   VERY IMPORTANT ========================================================"
Write-Host "!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!"
Write-Host "Using Set-AzWebApp with the -AppSettings parameter in Azure PowerShell will replace all existing application settings with the settings provided in the hashtable. It does not simply add or update individual settings; any settings not included in the provided hashtable will be removed."
Write-Host "Therefore, to update specific settings while retaining others, you must first retrieve the existing settings, modify them as needed, and then pass the complete, updated set of settings back to Set-AzWebApp."
Write-Host "=========================================================================================================="


$resourceGroupName = Read-Host "Enter the Resource Group Name"
$webAppName = Read-Host "Enter the Web App Name"

$ErrorActionPreference = 'Stop'

Write-Host "You need make sure run Connect-AzAccount command before run this. And you have access right for $webAppName."

$fileName = Read-Host "Enter the import json file name"
$fileContent = Get-Content -Path "$PSScriptRoot\$fileName" -Raw

Write-Host "========================================================================================"
Write-Host "Import Environment variables for App ($webAppName) from file $fileName"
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
        
        $settings = @{}
        
        foreach ($key in $jsonObject.PSObject.Properties.Name) {

            try
            {
                Write-Host "========================================================================================"
                Write-Host "Secret name : $key"
                Write-Host "Secret value : $($jsonObject.$($key))"

                $settings[$key] = $jsonObject.$key

                $counter++
            }
            catch
            {
                $_
                Write-Host "Failed import variables. Operation cancelled."
                Write-Host "========================================================================================"
                Write-Host "Imported total number of variables : $counter"
                Write-Host "========================================================================================"
                exit
            }
        }


        $secret = Set-AzWebApp -ResourceGroupName $resourceGroupName -Name $webAppName -AppSettings $settings -HttpLoggingEnabled $true

        Write-Host "========================================================================================"
        Write-Host "Imported total number of variables : $counter"
        Write-Host "========================================================================================"

    }
}
else 
{
    Write-Host "Operation cancelled."
}

Remove-Variable -Name * -ErrorAction SilentlyContinue