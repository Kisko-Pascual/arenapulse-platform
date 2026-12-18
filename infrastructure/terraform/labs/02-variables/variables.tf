variable "project" {
  description = "Name of the platform project"
  type        = string
  default     = "ArenaPulse"
  nullable    = false

  validation {
    condition     = can(regex("^[A-Za-z][A-Za-z0-9-]{2,29}$", var.project))
    error_message = "Project must contain 3 to 30 characters and start with a letter."
  }
}

variable "environment" {
  description = "Target deployment environment"
  type        = string
  default     = "development"
  nullable    = false

  validation {
    condition = contains(
      ["development", "staging", "production"],
      var.environment
    )

    error_message = "Environment must be development, staging or production."
  }
}

variable "region" {
  description = "Simulated AWS deployment region"
  type        = string
  default     = "eu-west-1"
  nullable    = false

  validation {
    condition = contains(
      ["eu-west-1", "eu-central-1", "eu-south-2"],
      var.region
    )

    error_message = "Region must be eu-west-1, eu-central-1 or eu-south-2."
  }
}

variable "nodes" {
  description = "Number of Kubernetes nodes"
  type        = number
  default     = 6
  nullable    = false

  validation {
    condition     = var.nodes >= 1 && var.nodes <= 12 && floor(var.nodes) == var.nodes
    error_message = "The number of nodes must be an integer between 1 and 12."
  }
}

variable "monitoring_enabled" {
  description = "Enable monitoring components"
  type        = bool
  default     = true
  nullable    = false
}

variable "high_availability" {
  description = "Request a highly available cluster topology"
  type        = bool
  default     = false
  nullable    = false
}

variable "environment_cidrs" {
  description = "Simulated private networks for each environment"
  type        = map(string)
  nullable    = false

  default = {
    development = "10.10.10.0/24"
    staging     = "10.10.20.0/24"
    production  = "10.10.30.0/24"
  }

  validation {
    condition = alltrue([
      for environment in ["development", "staging", "production"] :
      can(cidrhost(var.environment_cidrs[environment], 39))
    ])

    error_message = "Each environment must define a valid CIDR with sufficient host addresses."
  }
}

variable "node_profiles" {
  description = "Simulated compute profiles for Kubernetes node roles"

  type = object({
    control_plane = object({
      cpu        = number
      memory_mib = number
    })

    worker = object({
      cpu        = number
      memory_mib = number
    })
  })

  default = {
    control_plane = {
      cpu        = 2
      memory_mib = 2048
    }

    worker = {
      cpu        = 2
      memory_mib = 4096
    }
  }

  nullable = false

  validation {
    condition = alltrue([
      for profile in var.node_profiles :
      profile.cpu > 0 && profile.memory_mib > 0
    ])

    error_message = "CPU and memory allocations must be positive."
  }
}
