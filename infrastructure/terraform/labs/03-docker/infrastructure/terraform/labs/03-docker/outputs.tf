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
