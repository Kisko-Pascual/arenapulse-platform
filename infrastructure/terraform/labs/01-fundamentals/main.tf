terraform {
  required_version = ">= 1.6.0"
}

resource "terraform_data" "platform" {
  input = {
    project     = "ArenaPulse"
    environment = "development"
    region      = "eu-west-1"
    nodes       = 6
  }
}

output "platform_configuration" {
  description = "ArenaPulse platform configuration"
  value       = terraform_data.platform.output
}
