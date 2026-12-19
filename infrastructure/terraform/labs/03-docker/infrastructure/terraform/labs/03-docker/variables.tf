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
