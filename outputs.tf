output "vm_id" {
  description = "The ID of the Linux Virtual Machine."
  value       = azurerm_linux_virtual_machine.this.id
}

output "vm_name" {
  description = "The name of the Linux Virtual Machine."
  value       = azurerm_linux_virtual_machine.this.name
}

output "private_ip_address" {
  description = "The primary private IP address of the VM."
  value       = azurerm_linux_virtual_machine.this.private_ip_address
}

output "public_ip_address" {
  description = "The primary public IP address of the VM."
  value       = azurerm_linux_virtual_machine.this.public_ip_address
}

output "identity" {
  description = "The managed identity block of the VM."
  value       = azurerm_linux_virtual_machine.this.identity
}

output "data_disk_ids" {
  description = "Map of data disk names to their IDs."
  value       = { for k, v in azurerm_managed_disk.this : k => v.id }
}
