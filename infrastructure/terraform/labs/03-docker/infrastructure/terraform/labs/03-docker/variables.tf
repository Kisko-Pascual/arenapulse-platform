variable "docker_socket_path" {
  description = "Path to the local Docker Engine Unix socket"
  type        = string
  default     = "~/.colima/arenapulse/docker.sock"
  nullable    = false

  validation {
    condition = (
      startswith(var.docker_socket_path, "/") ||
      startswith(var.docker_socket_path, "~/")
    )

    error_message = "Docker socket path must be absolute or start with ~/."
  }
}

variable "project" {
  description = "Project identifier used for Docker resources"
  type        = string
  default     = "arenapulse"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,29}$", var.project))
    error_message = "Project must use lowercase letters, numbers and hyphens."
  }
}

variable "frontend_subnet" {
  description = "IPv4 subnet assigned to the frontend Docker network"
  type        = string
  default     = "172.28.10.0/24"
  nullable    = false

  validation {
    condition = try(
      cidrnetmask(var.frontend_subnet) == "255.255.255.0" &&
      cidrhost(var.frontend_subnet, 0) == split("/", var.frontend_subnet)[0],
      false
    )

    error_message = "The frontend subnet must be a valid IPv4 /24 network address."
  }
}

variable "nginx_image" {
  description = "Nginx container image"
  type        = string
  default     = "nginx:alpine"
  nullable    = false

  validation {
    condition     = length(trimspace(var.nginx_image)) > 0
    error_message = "The Nginx image must not be empty."
  }
}

variable "nginx_http_port" {
  description = "Local HTTP port published by the Nginx container"
  type        = number
  default     = 8081
  nullable    = false

  validation {
    condition = (
      var.nginx_http_port >= 1024 &&
      var.nginx_http_port <= 65535 &&
      floor(var.nginx_http_port) == var.nginx_http_port
    )

    error_message = "HTTP port must be an integer between 1024 and 65535."
  }
}

variable "nginx_memory_mib" {
  description = "Memory limit for the Nginx container in MiB"
  type        = number
  default     = 128
  nullable    = false

  validation {
    condition = (
      var.nginx_memory_mib >= 32 &&
      var.nginx_memory_mib <= 512 &&
      floor(var.nginx_memory_mib) == var.nginx_memory_mib
    )

    error_message = "Nginx memory must be between 32 and 512 MiB."
  }
}

variable "nginx_cpu_limit" {
  description = "CPU quota assigned to the Nginx container"
  type        = number
  default     = 0.5
  nullable    = false

  validation {
    condition = (
      var.nginx_cpu_limit >= 0.1 &&
      var.nginx_cpu_limit <= 2
    )

    error_message = "Nginx CPU allocation must be between 0.1 and 2 CPUs."
  }
}
