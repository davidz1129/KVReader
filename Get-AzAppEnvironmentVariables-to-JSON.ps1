# You must run Connect-AzAccount command
# You may need run Set-AzContext -Subscription 'SGFLEET NONPRODUCTION AU'
# Define your resource group name and web app name, sample in below
#$resourceGroupName = SGSSE2AU-SALPACK-RESOURCES
#$webAppName = SGSSE2AU-SALPACK-API-C

# Prompt user for input
$resourceGroupName = Read-Host "Enter the Resource Group Name"
$webAppName = Read-Host "Enter the Web App Name"

$ErrorActionPreference = 'Stop'

Write-Host "You need make sure run Connect-AzAccount command before run this. And you have access right for $webAppName."
Write-Host "You may need run Set-AzContext -Subscription 'SGFLEET NONPRODUCTION AU' after if you have trouble about more than one active subscription."

# Get the Web App object
$webapp = Get-AzWebApp -ResourceGroupName $resourceGroupName -Name $webAppName

# Access the App Settings
# The AppSettings property is a collection of NameValuePair objects

Write-Host "--- App Settings for $($webAppName) ---"

$y = "$webAppName.json"

$result = New-Object -TypeName PSObject

foreach ($setting in $webapp.SiteConfig.AppSettings) {

    Write-Host "$($setting.Name) : $($setting.Value)"

    $result | Add-Member -Type NoteProperty -Name $setting.Name -Value $setting.Value
}

$result | ConvertTo-Json | Set-Content $y
Write-Host ""
Write-Host "*****************************************"
Write-Host "Saved to file $($y)"
Write-Host "*****************************************"
Write-Host "     *****     "
Write-Host "   *       *   "
Write-Host "  *  O   O  *  "
Write-Host " *     ^     * "
Write-Host " *   \___/   * "
Write-Host "  *         *  "
Write-Host "   *       *   "
Write-Host "     *****     "
