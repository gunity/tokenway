variable "pve_endpoint" {
  description = "URL API Proxmox"
  type        = string
}

variable "pve_api_token" {
  description = "Proxmox API-token"
  type        = string
  sensitive   = true
}

variable "pve_insecure" {
  description = "Skip TLS cert check"
  type        = bool
  default     = false
}

variable "pve_node" {
  description = "Proxmox node name"
  type        = string
  default     = "pve"
}

variable "pve_image_datastore" {
  description = "Datastore for images"
  type        = string
  default     = "local"
}

variable "pve_vm_datastore" {
  description = "Datastore for VM disks"
  type        = string
  default     = "local-lvm"
}

variable "ip_cidr" {
  description = "VM IP with prefix length"
  type        = string
}

variable "gateway" {
  description = "Default gateway"
  type        = string
}

variable "dns_servers" {
  description = "DNS servers"
  type        = list(string)
}

variable "ssh_public_key_file" {
  description = "Public SSH key"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}
