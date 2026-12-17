terraform {
  required_version = ">= 1.6.0, < 2.0.0"
}

resource "terraform_data" "platform" {
  input = {
    project     = "ArenaPulse"
    environment = "development"
    region      = "eu-west-1"
    nodes       = 6
  }

  triggers_replace = "v1"

  lifecycle {
    create_before_destroy = true
    prevent_destroy       = false
  }
}

output "platform_configuration" {
  description = "ArenaPulse platform configuration"
  value       = terraform_data.platform.output
}

output "platform_id" {
  description = "Unique identifier of the managed platform resource"
  value       = terraform_data.platform.id
}
