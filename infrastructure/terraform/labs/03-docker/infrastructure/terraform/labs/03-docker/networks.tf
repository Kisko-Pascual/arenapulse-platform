resource "docker_network" "frontend" {
  name   = local.frontend_network_name
  driver = "bridge"

  ipam_config {
    subnet  = var.frontend_subnet
    gateway = local.frontend_gateway
  }

  dynamic "labels" {
    for_each = local.common_labels

    content {
      label = labels.key
      value = labels.value
    }
  }
}
