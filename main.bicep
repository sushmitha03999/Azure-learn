targetScope = 'subscription'

param location string = 'centralindia'
param rgName string = 'rg-learn-github'

resource rg 'Microsoft.Resources/resourceGroups@2024-03-01' = {
  name: rgName
  location: location
}

module storage 'storage.bicep' = {
  name: 'storageDeploy'
  scope: rg
  params: {
    location: location
  }
}
