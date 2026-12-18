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
