locals {
  frontend_network_name = "${var.project}-frontend"

  frontend_gateway = cidrhost(var.frontend_subnet, 1)

  common_labels = {
    project     = var.project
    managed_by  = "terraform"
    environment = "local"
    laboratory  = "03-docker"
  }
}
