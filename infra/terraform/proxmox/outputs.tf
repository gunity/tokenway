output "vm_id" {
  description = "VMID"
  value       = proxmox_virtual_environment_vm.k3s.vm_id
}

output "ip" {
  description = "VM IP"
  value       = split("/", var.ip_cidr)[0]
}
