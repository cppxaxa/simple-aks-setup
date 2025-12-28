// Bicep file for creating a cheap AKS cluster
targetScope = 'subscription'

param resourceGroupName string = 'cheap-aks-rg'
param location string = 'eastus'
param clusterName string = 'cheap-aks'
param nodeCount int = 1
param nodeVmSize string = 'Standard_B2s'

// Create Resource Group
resource rg 'Microsoft.Resources/resourceGroups@2021-04-01' = {
  name: resourceGroupName
  location: location
}

// Create AKS Cluster
module aks 'aks-cluster.bicep' = {
  name: 'aksDeployment'
  scope: rg
  params: {
    clusterName: clusterName
    location: location
    nodeCount: nodeCount
    nodeVmSize: nodeVmSize
  }
}

output resourceGroupName string = rg.name
output aksClusterName string = clusterName
