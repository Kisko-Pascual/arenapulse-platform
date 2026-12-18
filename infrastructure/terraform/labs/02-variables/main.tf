resource "terraform_data" "platform" {
  input = {
    project     = var.project
    environment = var.environment
    region      = var.region
    nodes       = var.nodes

    cluster_name    = local.cluster_name
    resource_prefix = local.resource_prefix

    topology = {
      high_availability = var.high_availability
      control_planes    = local.control_plane_count
      workers           = local.worker_count
    }

    monitoring = {
      enabled = var.monitoring_enabled
      status  = local.monitoring_status
    }

    tags = local.common_tags
  }

  lifecycle {
    precondition {
      condition     = local.worker_count >= 1
      error_message = "The cluster must contain at least one worker node."
    }
  }
}
