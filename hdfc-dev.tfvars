
#when we are executing the dev environment we need to explicit reference this demo-dev.tfvars file
# so that it can call the values inside this file during execution 
rg_name         = "rg-demo-dev"
demo_vm_name     = "demo-dev-vm01"
nic_name        = "demo-dev-nic1"
subscription_id = "ffa2837b-7ffe-444a-bab6-a45fc3eff8fc"
demo_vm_size     = "Standard_D2s_v3"
vnet_name       = "demo-dev-vnet-vm01"
subnet_name     = "demo-dev-sub-vm01"