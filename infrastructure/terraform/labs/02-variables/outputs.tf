output "cluster_name" {
  description = "Generated Kubernetes cluster name"
  value       = local.cluster_name
}

output "resource_prefix" {
  description = "Common infrastructure resource prefix"
  value       = local.resource_prefix
}

output "cluster_topology" {
  description = "Calculated cluster topology"

  value = {
    total_nodes       = var.nodes
    control_planes    = local.control_plane_count
    workers           = local.worker_count
    high_availability = var.high_availability
  }
}

output "monitoring_status" {
  description = "Monitoring configuration status"
  value       = local.monitoring_status
}

output "is_production" {
  description = "Whether the target environment is production"
  value       = local.is_production
}

output "common_tags" {
  description = "Common infrastructure tags"
  value       = local.common_tags
}

output "platform_configuration" {
  description = "Simulated ArenaPulse platform configuration"
  value       = terraform_data.platform.output
}

output "platform_id" {
  description = "Unique identifier of the platform resource"
  value       = terraform_data.platform.id
}

output "node_count" {
  description = "Configured number of Kubernetes nodes"
  value       = var.nodes
}

output "network_cidr" {
  description = "Simulated environment network"
  value       = local.network_cidr
}

output "control_plane_nodes" {
  description = "Generated control plane definitions"
  value       = local.control_plane_nodes
}

output "worker_nodes" {
  description = "Generated worker definitions"
  value       = local.worker_nodes
}

output "nodes_by_name" {
  description = "Node definitions indexed by hostname"
  value       = local.nodes_by_name
}

output "node_names" {
  description = "Generated Kubernetes node names"
  value       = local.all_nodes[*].name
}

output "cluster_capacity" {
  description = "Total simulated cluster capacity"
  value       = local.cluster_capacity
}

output "node_ids" {
  description = "Terraform-managed node identifiers"

  value = {
    for name, node in terraform_data.node :
    name => node.id
  }
}

output "managed_nodes" {
  description = "Managed nodes including their Terraform resource IDs"

  value = {
    for name, node in terraform_data.node :
    name => {
      id         = node.id
      role       = node.output.role
      private_ip = node.output.private_ip
      cpu        = node.output.cpu
      memory_mib = node.output.memory_mib
    }
  }
}

output "managed_node_count" {
  description = "Number of individually managed node resources"
  value       = length(terraform_data.node)
}
