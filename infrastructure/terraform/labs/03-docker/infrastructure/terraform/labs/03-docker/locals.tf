locals {
  frontend_network_name = "${var.project}-frontend"

  frontend_gateway = cidrhost(var.frontend_subnet, 1)

  common_labels = {
    project     = var.project
    managed_by  = "terraform"
    environment = "local"
    laboratory  = "03-docker"
  }

  nginx_container_name = "${var.project}-proxy"

  nginx_endpoint = "http://127.0.0.1:${var.nginx_http_port}"

  nginx_labels = merge(local.common_labels, {
    application = "nginx"
    component   = "reverse-proxy"
    tier        = "frontend"
  })
}
