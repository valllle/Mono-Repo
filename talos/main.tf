resource "talos_machine_secrets" "this" {}

data "talos_machine_configuration" "controlplane" {
  cluster_name     = var.cluster_name
  cluster_endpoint = var.cluster_endpoint
  machine_type     = "controlplane"
  machine_secrets  = talos_machine_secrets.this.machine_secrets
}

data "talos_machine_configuration" "worker" {
  cluster_name     = var.cluster_name
  cluster_endpoint = var.cluster_endpoint
  machine_type     = "worker"
  machine_secrets  = talos_machine_secrets.this.machine_secrets
}

data "talos_client_configuration" "client" {
  cluster_name         = var.cluster_name
  client_configuration = talos_machine_secrets.this.client_configuration
  endpoints            = [for k, v in var.node_data.controlplanes : k]
}

resource "talos_machine_configuration_apply" "nodes" {
  for_each             = local.nodes
  node                 = each.key
  client_configuration = talos_machine_secrets.this.client_configuration

  machine_configuration_input = (
    each.value.machine_type == "controlplane"
    ? data.talos_machine_configuration.controlplane.machine_configuration
    : data.talos_machine_configuration.worker.machine_configuration
  )


  config_patches = concat(
    [
      templatefile("${path.module}/templates/install.yaml.tmpl", {
        schematic         = talos_image_factory_schematic.nodes[each.key].id
        talos_version     = var.talos_version
        install_disk      = each.value.install_disk
        network_interface = each.value.network_interface
      })
    ],
    local.node_config_patches[each.key],
    concat(
      [
        file("${path.module}/files/network.yaml"),
        file("${path.module}/files/nodesettings.yaml")
      ],
      each.value.machine_type == "controlplane" ? [
        file("${path.module}/files/controlplanesettings.yaml")
      ] : []
    )
  )
}

resource "talos_cluster" "main" {
  depends_on = [
    talos_machine_configuration_apply.nodes
  ]

  node                 = var.bootstrap_node
  control_plane_nodes  = keys(var.node_data.controlplanes)
  client_configuration = talos_machine_secrets.this.client_configuration
  kubernetes_version   = var.kubernetes_version
}

resource "talos_cluster_kubeconfig" "kubeconfig" {
  depends_on = [
    talos_cluster.main
  ]

  client_configuration = talos_machine_secrets.this.client_configuration

  node = keys(var.node_data.controlplanes)[0]
}
