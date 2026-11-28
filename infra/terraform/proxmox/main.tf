resource "proxmox_download_file" "debian13" {
  content_type = "import"
  datastore_id = var.pve_image_datastore
  node_name    = var.pve_node
  url          = "https://cloud.debian.org/images/cloud/trixie/latest/debian-13-genericcloud-amd64.qcow2"
  overwrite    = false
}

resource "proxmox_virtual_environment_vm" "k3s" {
  name      = "tokenway-k3s-01"
  node_name = var.pve_node

  stop_on_destroy = true

  cpu {
    cores = 4
    type  = "host"
  }

  memory {
    dedicated = 8192
  }

  disk {
    datastore_id = var.pve_vm_datastore
    import_from  = proxmox_download_file.debian13.id
    interface    = "virtio0"
    discard      = "on"
    size         = 50
  }

  network_device {}

  operating_system {
    type = "l26"
  }

  serial_device {}

  initialization {
    datastore_id = var.pve_vm_datastore

    dns {
      servers = var.dns_servers
    }

    ip_config {
      ipv4 {
        address = var.ip_cidr
        gateway = var.gateway
      }
    }

    user_account {
      username = "debian"
      keys     = [trimspace(file(pathexpand(var.ssh_public_key_file)))]
    }
  }
}
