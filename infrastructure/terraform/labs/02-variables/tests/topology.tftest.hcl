run "development_topology" {
  command = plan

  variables {
    project           = "ArenaPulse"
    environment       = "development"
    nodes             = 3
    high_availability = false
  }

  assert {
    condition     = output.cluster_topology.control_planes == 1
    error_message = "Development must contain one control plane."
  }

  assert {
    condition     = output.cluster_topology.workers == 2
    error_message = "Development must contain two workers."
  }

  assert {
    condition     = output.managed_node_count == 3
    error_message = "Development must contain three managed nodes."
  }
}

run "staging_topology" {
  command = plan

  variables {
    project           = "ArenaPulse"
    environment       = "staging"
    region            = "eu-west-1"
    nodes             = 6
    high_availability = true
  }

  assert {
    condition     = output.cluster_topology.control_planes == 3
    error_message = "Staging must contain three control planes."
  }

  assert {
    condition     = output.cluster_topology.workers == 3
    error_message = "Staging must contain three workers."
  }

  assert {
    condition     = output.managed_node_count == 6
    error_message = "Staging must contain six managed nodes."
  }

  assert {
    condition     = output.network_cidr == "10.10.20.0/24"
    error_message = "Staging must use its designated network."
  }

  assert {
    condition     = output.cluster_capacity.total_memory_gib == 18
    error_message = "Unexpected staging memory capacity."
  }

  assert {
    condition     = output.cluster_capacity.total_cpu == 12
    error_message = "Unexpected staging CPU capacity."
  }
}

run "production_topology" {
  command = plan

  variables {
    project            = "ArenaPulse"
    environment        = "production"
    region             = "eu-central-1"
    nodes              = 9
    high_availability  = true
    monitoring_enabled = true
  }

  assert {
    condition     = output.is_production
    error_message = "Production environment was not detected."
  }

  assert {
    condition     = output.cluster_topology.control_planes == 3
    error_message = "Production must contain three control planes."
  }

  assert {
    condition     = output.cluster_topology.workers == 6
    error_message = "Production must contain six workers."
  }

  assert {
    condition     = output.managed_node_count == 9
    error_message = "Production must contain nine managed nodes."
  }

  assert {
    condition     = output.monitoring_status == "enabled"
    error_message = "Production monitoring must be enabled."
  }

  assert {
    condition     = output.cluster_capacity.total_memory_gib == 30
    error_message = "Unexpected production memory capacity."
  }

  assert {
    condition     = output.cluster_capacity.total_cpu == 18
    error_message = "Unexpected production CPU capacity."
  }
}

run "unique_node_addresses" {
  command = plan

  variables {
    environment       = "staging"
    nodes             = 6
    high_availability = true
  }

  assert {
    condition = (
      length(distinct(local.all_nodes[*].private_ip))
      == length(local.all_nodes)
    )

    error_message = "Duplicate private IP addresses detected."
  }

  assert {
    condition = (
      length(distinct(local.all_nodes[*].name))
      == length(local.all_nodes)
    )

    error_message = "Duplicate node hostnames detected."
  }
}

run "reject_invalid_node_count" {
  command = plan

  variables {
    nodes = 0
  }

  expect_failures = [
    var.nodes
  ]
}

run "reject_invalid_environment" {
  command = plan

  variables {
    environment = "testing"
  }

  expect_failures = [
    var.environment
  ]
}

run "reject_insufficient_ha_nodes" {
  command = plan

  variables {
    nodes             = 2
    high_availability = true
  }

  expect_failures = [
    terraform_data.platform
  ]
}
