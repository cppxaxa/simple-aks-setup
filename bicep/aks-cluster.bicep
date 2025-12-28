// AKS Cluster Module
param clusterName string
param location string
param nodeCount int
param nodeVmSize string

resource aksCluster 'Microsoft.ContainerService/managedClusters@2023-10-01' = {
  name: clusterName
  location: location
  sku: {
    name: 'Base'
    tier: 'Free'
  }
  identity: {
    type: 'SystemAssigned'
  }
  properties: {
    dnsPrefix: '${clusterName}-dns'
    agentPoolProfiles: [
      {
        name: 'nodepool1'
        count: nodeCount
        vmSize: nodeVmSize
        osType: 'Linux'
        mode: 'System'
      }
    ]
    linuxProfile: {
      adminUsername: 'azureuser'
      ssh: {
        publicKeys: [
          {
            keyData: 'ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQC7zswhYZ8z6qnbFvFpCqJm5WheU4GWeZN/change-this-to-your-ssh-key'
          }
        ]
      }
    }
  }
}

output aksClusterId string = aksCluster.id
output aksFqdn string = aksCluster.properties.fqdn
