locals {
  project_slug = lower(var.project)

  cluster_name = "${local.project_slug}-${var.environment}"

  resource_prefix = "${local.cluster_name}-${var.region}"

  is_production = var.environment == "production"

  control_plane_count = var.high_availability ? 3 : 1

  worker_count = var.nodes - local.control_plane_count

  monitoring_status = var.monitoring_enabled ? "enabled" : "disabled"

  common_tags = {
    Project     = var.project
    Environment = var.environment
    ManagedBy   = "Terraform"
    Region      = var.region
  }
}
