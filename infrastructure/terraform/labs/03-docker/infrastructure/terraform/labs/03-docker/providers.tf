provider "docker" {
  host = "unix://${pathexpand(var.docker_socket_path)}"
}
