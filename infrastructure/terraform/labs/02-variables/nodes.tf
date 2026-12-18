locals {
  network_cidr = var.environment_cidrs[var.environment]

  control_plane_nodes = [
    for i in range(local.control_plane_count) : {
      name = format(
        "%s-cp-%02d",
        local.cluster_name,
        i + 1
      )

      role        = "control-plane"
      index       = i + 1
      private_ip  = cidrhost(local.network_cidr, 10 + i)
      cpu         = var.node_profiles.control_plane.cpu
      memory_mib  = var.node_profiles.control_plane.memory_mib
      environment = var.environment

      tags = merge(local.common_tags, {
        Role = "control-plane"
      })
    }
  ]

  worker_nodes = [
    for i in range(max(0, local.worker_count)) : {
      name = format(
        "%s-worker-%02d",
        local.cluster_name,
        i + 1
      )

      role        = "worker"
      index       = i + 1
      private_ip  = cidrhost(local.network_cidr, 20 + i)
      cpu         = var.node_profiles.worker.cpu
      memory_mib  = var.node_profiles.worker.memory_mib
      environment = var.environment

      tags = merge(local.common_tags, {
        Role = "worker"
      })
    }
  ]

  all_nodes = concat(
    local.control_plane_nodes,
    local.worker_nodes
  )

  nodes_by_name = {
    for node in local.all_nodes :
    node.name => node
  }

  cluster_capacity = {
    total_nodes = length(local.all_nodes)

    total_cpu = sum([
      for node in local.all_nodes : node.cpu
    ])

    total_memory_mib = sum([
      for node in local.all_nodes : node.memory_mib
    ])

    total_memory_gib = sum([
      for node in local.all_nodes : node.memory_mib
    ]) / 1024
  }
}
