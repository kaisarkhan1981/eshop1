param webAppName string = uniqueString(resourceGroup().id)
param sku string = 'B1'
param location string = resourceGroup().location

var appServicePlanName = toLower('appserviceplan-${webAppName}')

resource appServicePlan 'Microsoft.Web/serverfarms@2020-06-01' = {
  name: appServicePlanName
  location: location
  kind: 'linux'

  sku: {
    name: sku
    tier: 'Basic'
    size: 'B1'
    capacity: 1
  }

  properties: {
    reserved: true
  }
}

resource appService 'Microsoft.Web/sites@2020-06-01' = {
  name: webAppName
  kind: 'app,linux'
  location: location

  properties: {
    serverFarmId: appServicePlan.id

    siteConfig: {
      linuxFxVersion: 'DOTNETCORE|8.0'

      appSettings: [
        {
          name: 'ASPNETCORE_ENVIRONMENT'
          value: 'Development'
        }
        {
          name: 'UseOnlyInMemoryDatabase'
          value: 'true'
        }
      ]
    }

    httpsOnly: true
  }
}
