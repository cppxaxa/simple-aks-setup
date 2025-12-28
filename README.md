## Steps

az login

![alt text](image.png)

az group create --name cheap-aks-rg --location eastus

![alt text](image-1.png)

az aks create --resource-group cheap-aks-rg --name cheap-aks --node-count 1 --node-vm-size Standard_B2s --tier Free --generate-ssh-keys

![alt text](image-2.png)

