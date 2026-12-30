variable "resource_group_name" {
  description = "Trainer-assigned Azure Resource Group"
  type        = string
  default     = "RG-Birlasoft36"
}

variable "location" {
  description = "Approved Azure region"
  type        = string
  default     = "centralindia"
}

variable "vm_name" {
  description = "LabAssist VM name"
  type        = string
  default     = "labassist-puneet-vm"
}

variable "vm_size" {
  description = "Trainer-approved VM SKU"
  type        = string
}

variable "admin_username" {
  description = "Linux VM administrator username"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key" {
  description = "Approved SSH public key"
  type        = string
}

variable "admin_cidr" {
  description = "Approved SSH source CIDR"
  type        = string
}

variable "managed_identity_id" {
  description = "Trainer-provided user-assigned managed identity resource ID"
  type        = string
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)

  default = {
    project     = "LabAssist"
    environment = "training"
    owner       = "Puneet"
  }
}