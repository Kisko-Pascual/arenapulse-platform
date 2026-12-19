output "docker_bridge_id" {
  description = "Identifier of the existing Docker bridge network"
  value       = data.docker_network.default_bridge.id
}

output "docker_bridge_name" {
  description = "Name of the existing Docker bridge network"
  value       = data.docker_network.default_bridge.name
}

output "docker_bridge_driver" {
  description = "Network driver used by the default Docker bridge"
  value       = data.docker_network.default_bridge.driver
}

output "frontend_network" {
  description = "Terraform-managed frontend Docker network"

  value = {
    id      = docker_network.frontend.id
    name    = docker_network.frontend.name
    driver  = docker_network.frontend.driver
    subnet  = var.frontend_subnet
    gateway = local.frontend_gateway
  }
}

output "nginx_image" {
  description = "Terraform-managed Nginx image"

  value = {
    name     = docker_image.nginx.name
    image_id = docker_image.nginx.image_id
  }
}

output "nginx_container" {
  description = "Terraform-managed Nginx container"

  value = {
    id       = docker_container.proxy.id
    name     = docker_container.proxy.name
    image    = docker_container.proxy.image
    network  = docker_network.frontend.name
    endpoint = local.nginx_endpoint
  }
}

output "nginx_endpoint" {
  description = "Local HTTP endpoint for Nginx"
  value       = local.nginx_endpoint
}

