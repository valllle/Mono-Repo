locals {
  nodes = merge(
    {
      for ip, node in var.node_data.controlplanes :
      ip => merge(node, {
        machine_type = "controlplane"
      })
    },
    {
      for ip, node in var.node_data.workers :
      ip => merge(node, {
        machine_type = "worker"
      })
    }
  )

  node_labels = {
    for ip, node in local.nodes :
    ip => merge(
      var.common_settings.labels,
      node.labels
    )
  }

  node_extensions = {
    for ip, node in local.nodes :
    ip => distinct(concat(
      var.common_settings.extensions,
      node.extensions
    ))
  }
}

locals {
  node_config_patches = {
    for ip, node in local.nodes :
    ip => concat(
      [
        yamlencode({
          apiVersion = "v1alpha1"
          kind       = "KubeNodeConfig"

          labels = local.node_labels[ip]
        })
      ],

      node.longhorn_disk != null ? [
        yamlencode({
          apiVersion = "v1alpha1"
          kind       = "UserVolumeConfig"

          name       = "longhorn"
          volumeType = "disk"

          provisioning = {
            diskSelector = {
              match = "disk.dev_path == \"${node.longhorn_disk}\""
            }
          }
        })
      ] : []
    )
  }
}
