variable "cluster_name" {
  default = "homelab"
}

variable "cluster_endpoint" {
  default = "https://lab.baumann.technology:6443"
}

variable "talos_version" {
  default = "v1.14.7"
}

variable "kubernetes_version" {
  default = "v1.37.1"
}

variable "common_settings" {
  description = "Shared Settings for nodes"
  type = object({
    extensions = optional(list(string), [])
    labels     = optional(map(string), {})
  })
  default = {
    extensions = [
      "siderolabs/iscsi-tools",
      "siderolabs/util-linux-tools"
    ]
    labels = {
      "node.kubernetes.io/exclude-from-external-load-balancers" = ""
    }
  }
}

variable "node_data" {
  description = "A map of node data"

  type = object({
    controlplanes = map(object({
      install_disk      = string
      network_interface = string
      longhorn_disk     = optional(string)
      extensions        = optional(list(string), [])
      labels            = optional(map(string), {})
    }))

    workers = map(object({
      install_disk      = string
      network_interface = string
      longhorn_disk     = optional(string)
      extensions        = optional(list(string), [])
      labels            = optional(map(string), {})
    }))
  })

  default = {
    controlplanes = {
      "192.168.20.231" = {
        install_disk      = "/dev/sda"
        network_interface = "enp1s0"
        longhorn_disk     = "/dev/sdb"

        labels = {
          "node.longhorn.io/create-default-disk"  = "true"
          "node-role.kubernetes.io/control-plane" = ""
        }
      }

      "192.168.20.232" = {
        install_disk      = "/dev/sda"
        network_interface = "enp1s0"
        longhorn_disk     = "/dev/sdb"

        labels = {
          "node.longhorn.io/create-default-disk"  = "true"
          "node-role.kubernetes.io/control-plane" = ""
        }
      }

      "192.168.20.233" = {
        install_disk      = "/dev/sda"
        network_interface = "enp1s0"
        longhorn_disk     = "/dev/sdb"

        labels = {
          "node.longhorn.io/create-default-disk"  = "true"
          "node-role.kubernetes.io/control-plane" = ""
        }
      }
    }

    workers = {
      "192.168.20.240" = {
        install_disk      = "/dev/nvme0n1"
        network_interface = "enp191s0"
        longhorn_disk     = "/dev/nvme1n1"

        labels = {
          "node.longhorn.io/create-default-disk" = "true"
          "hardware.baumann.technology/gpu"      = ""
        }
      }
    }
  }
  validation {
    condition = length(setintersection(
      toset(keys(var.node_data.controlplanes)),
      toset(keys(var.node_data.workers))
    )) == 0

    error_message = "ERROR: Use each IP only once on either control or worker nodes"
  }

  validation {
    condition = length(var.node_data.controlplanes) > 0

    error_message = "ERROR: Create at least one controlplane node"
  }
}

variable "bootstrap_node" {
  description = "IP of bootstrap node"
  type        = string
  default     = "192.168.20.231"
  validation {
    condition = contains(
      keys(var.node_data.controlplanes),
      var.bootstrap_node
    )

    error_message = "ERROR: bootstrap_node must match a control-plane node"
  }
}
