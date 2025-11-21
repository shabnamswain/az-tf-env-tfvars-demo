#NIC Variables 

variable "nic_name" {
  description = "(Required) The name of the Network Interface. Changing this forces a new resource to be created."
  type        = string
  # default     = "demo-nic"
}


variable "tags" {
  default = {
    architect     = "aws"
    environment   = "dev"
    project-owner = "google"
    client        = "azure"
  }
}

variable "nic_name_ip_configuration" {
  description = ""
  type        = string
  default     = "demo_vm-nic01-ip-name"
}

variable "subscription_id" {
  description = "SubscriptionID "
  type        = string
}

#VNET
variable "vnet_name" {
  description = "Name of the VNET"
  type        = string
}

variable "subnet_name" {
  description = "Name of the Subnet"
  type        = string
}

#RG variables

variable "rg_name" {
  description = "rg name"
  type        = string
}

variable "location" {
  type    = string
  default = "eastus2"
}

variable "demo_vm_admin_username" {
  description = "(Optional) The ID of the Subnet where this Network Interface should be located in."
  type        = string
  default     = "dev-admin"
}

variable "demo_vm_storage_account_type" {
  description = "(Optional) The Type of Storage Account which should back this the Internal OS Disk. Possible values are Standard_LRS, StandardSSD_LRS, Premium_LRS, StandardSSD_ZRS and Premium_ZRS. Changing this forces a new resource to be created."
  type        = string
  default     = "Standard_LRS"
}

variable "demo_vm_name" {
  description = "(Required) The name of the Windows Virtual Machine. Changing this forces a new resource to be created."
  type        = string
  # default     = "demo-vm-nic01"
}


variable "demo_vm_admin_password" {
  description = ""
  type        = string
  default     = "nbcghfyjf@gdrytiu123"
}

variable "demo_vm_size" {
  description = "vm size"
  type        = string
  # default     = "Standard_D2s_v3"
}