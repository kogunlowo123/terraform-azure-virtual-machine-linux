locals {
  default_tags = merge(var.tags, {
    ManagedBy = "Terraform"
    Module    = "terraform-azure-virtual-machine-linux"
  })

  identity_type = var.identity_type
  identity_ids  = var.identity_type == "UserAssigned" || var.identity_type == "SystemAssigned, UserAssigned" ? var.identity_ids : null
}
