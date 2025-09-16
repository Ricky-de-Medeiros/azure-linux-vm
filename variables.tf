variable "location" {
  description = "Azure region"
  type        = string
  default     = "australiaeast"
}

variable "prefix" {
  description = "Name prefix for resources"
  type        = string
  default     = "rickdemo"
}

variable "admin_username" {
  description = "Admin username for the VM"
  type        = string
  default     = "azureuser"
}

variable "admin_ssh_public_key" {
  description = "SSH public key text (e.g., contents of ~/.ssh/id_ed25519.pub)"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to SSH to the VM (use your IP/CIDR)"
  type        = string
  default     = "0.0.0.0/0" # ⚠️ Restrict this in real use!
}

variable "vm_size" {
  description = "VM size"
  type        = string
  default     = "Standard_B1s"
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default     = {
    env = "demo"
  }
}
