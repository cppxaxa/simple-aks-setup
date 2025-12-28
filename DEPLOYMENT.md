# Deployment Instructions

## Bicep Deployment

```bash
cd bicep

# Deploy at subscription scope
az deployment sub create \
  --location eastus \
  --template-file main.bicep

# Or deploy resource group first, then AKS
az group create --name cheap-aks-rg --location eastus
az deployment group create \
  --resource-group cheap-aks-rg \
  --template-file aks-cluster.bicep \
  --parameters clusterName=cheap-aks nodeCount=1 nodeVmSize=Standard_B2s
```

## ARM Template Deployment

```bash
cd arm

# Generate SSH key if needed
ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa -N ""

# Deploy
az deployment sub create \
  --location eastus \
  --template-file azuredeploy.json \
  --parameters sshPublicKey="$(cat ~/.ssh/id_rsa.pub)"
```

## Terraform Deployment

```bash
cd terraform

# Initialize Terraform
terraform init

# Plan the deployment
terraform plan

# Apply the deployment
terraform apply

# Get kubeconfig
az aks get-credentials --resource-group cheap-aks-rg --name cheap-aks

# Destroy resources when done
terraform destroy
```

## Notes

- **Bicep**: Native Azure IaC language, cleanest syntax, requires `az cli`
- **ARM**: JSON-based Azure native templates, more verbose
- **Terraform**: Multi-cloud IaC tool, requires Terraform CLI and Azure provider
- All three create the same resources: a resource group and a Free tier AKS cluster with 1 Standard_B2s node
- For Bicep's SSH key, you'll need to replace the placeholder in `aks-cluster.bicep` or modify it to read from a file
- For ARM template, SSH key must be provided as a parameter
- For Terraform, it automatically reads from `~/.ssh/id_rsa.pub`
