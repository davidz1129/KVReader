# Define your resource group name and web app name
$resourceGroupName = "SGSSE2AU-SALPACK-RESOURCES"
$webAppName = "SGSSE2AU-SALPACK-API-C"

# Get the Web App object
$webapp = Get-AzWebApp -ResourceGroupName $resourceGroupName -Name $webAppName

# Access the App Settings
# The AppSettings property is a collection of NameValuePair objects
# You can iterate through them to get individual settings or convert them to a hash table

# Option 1: Iterate and display individual settings
Write-Host "--- App Settings for $($webAppName) ---"
foreach ($setting in $webapp.SiteConfig.AppSettings) {
    Write-Host "$($setting.Name) = $($setting.Value)"
}

# Option 2: Convert to a hash table for easier access or modification
$appSettingsHashTable = @{}
foreach ($setting in $webapp.SiteConfig.AppSettings) {
    $appSettingsHashTable[$setting.Name] = $setting.Value
}

# Now you can access individual settings by name
Write-Host "`nValue of MySetting: $($appSettingsHashTable.MySetting)"
