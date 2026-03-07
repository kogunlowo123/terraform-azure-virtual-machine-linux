variable "name" {
  description = "Name of the Linux virtual machine."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "location" {
  description = "Azure region for deployment."
  type        = string
}

variable "size" {
  description = "VM size (e.g., Standard_D2s_v3)."
  type        = string
  default     = "Standard_D2s_v3"
}

variable "admin_username" {
  description = "Admin username for the VM."
  type        = string
  default     = "azureadmin"
}

variable "admin_ssh_public_key" {
  description = "SSH public key for authentication."
  type        = string
}

variable "disable_password_authentication" {
  description = "Disable password authentication."
  type        = bool
  default     = true
}

variable "network_interface_ids" {
  description = "List of network interface IDs to attach."
  type        = list(string)
}

variable "zone" {
  description = "Availability zone for the VM."
  type        = string
  default     = null
}

variable "source_image_reference" {
  description = "Source image reference for the VM."
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
  default = {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}

variable "os_disk_size_gb" {
  description = "OS disk size in GB."
  type        = number
  default     = 30
}

variable "os_disk_type" {
  description = "OS disk storage account type."
  type        = string
  default     = "Premium_LRS"
}

variable "os_disk_caching" {
  description = "OS disk caching type."
  type        = string
  default     = "ReadWrite"
}

variable "data_disks" {
  description = "Map of additional managed data disks."
  type = map(object({
    disk_size_gb         = number
    storage_account_type = optional(string, "Premium_LRS")
    caching              = optional(string, "ReadOnly")
    lun                  = number
    create_option        = optional(string, "Empty")
  }))
  default = {}
}

variable "enable_disk_encryption" {
  description = "Enable disk encryption using a Disk Encryption Set."
  type        = bool
  default     = false
}

variable "disk_encryption_set_id" {
  description = "Disk Encryption Set ID for encrypting disks."
  type        = string
  default     = null
}

variable "enable_boot_diagnostics" {
  description = "Enable boot diagnostics."
  type        = bool
  default     = true
}

variable "boot_diagnostics_storage_uri" {
  description = "Storage account URI for boot diagnostics. Use null for managed storage."
  type        = string
  default     = null
}

variable "enable_azure_monitor_agent" {
  description = "Install Azure Monitor Agent extension."
  type        = bool
  default     = true
}

variable "data_collection_rule_id" {
  description = "Data Collection Rule ID for Azure Monitor Agent."
  type        = string
  default     = null
}

variable "enable_backup" {
  description = "Enable Azure Backup for the VM."
  type        = bool
  default     = false
}

variable "recovery_vault_name" {
  description = "Recovery Services vault name for backup."
  type        = string
  default     = null
}

variable "backup_policy_id" {
  description = "Backup policy ID."
  type        = string
  default     = null
}

variable "custom_data" {
  description = "Base64-encoded custom data (cloud-init) for the VM."
  type        = string
  default     = null
}

variable "identity_type" {
  description = "Type of managed identity (SystemAssigned, UserAssigned, or both)."
  type        = string
  default     = "SystemAssigned"
}

variable "identity_ids" {
  description = "List of user-assigned managed identity IDs."
  type        = list(string)
  default     = []
}

variable "patch_mode" {
  description = "Patching mode for the VM."
  type        = string
  default     = "AutomaticByPlatform"
}

variable "extensions" {
  description = "Map of additional VM extensions."
  type = map(object({
    publisher                  = string
    type                       = string
    type_handler_version       = string
    auto_upgrade_minor_version = optional(bool, true)
    settings                   = optional(string, "{}")
    protected_settings         = optional(string)
  }))
  default = {}
}

variable "tags" {
  description = "Tags to apply to all resources."
  type        = map(string)
  default     = {}
}
