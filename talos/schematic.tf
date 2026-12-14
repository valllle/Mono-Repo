data "talos_image_factory_extensions_versions" "nodes" {
  for_each = local.nodes

  talos_version = var.talos_version

  filters = {
    names = local.node_extensions[each.key]
  }
}

resource "talos_image_factory_schematic" "nodes" {
  for_each = local.nodes

  schematic = yamlencode({
    customization = {
      systemExtensions = {
        officialExtensions = data.talos_image_factory_extensions_versions.nodes[each.key].extensions_info[*].name
      }
    }
  })
}
