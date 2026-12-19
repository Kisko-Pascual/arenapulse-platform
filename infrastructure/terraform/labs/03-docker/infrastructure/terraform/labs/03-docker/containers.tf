resource "docker_container" "proxy" {
  name        = local.nginx_container_name
  memory_swap = var.nginx_memory_mib * 2
  image       = docker_image.nginx.image_id

  restart = "unless-stopped"

  memory = var.nginx_memory_mib
  cpus   = tostring(var.nginx_cpu_limit)

  ports {
    internal = 80
    external = var.nginx_http_port
    ip       = "127.0.0.1"
    protocol = "tcp"
  }

  networks_advanced {
    name = docker_network.frontend.name

    aliases = [
      "proxy",
      "nginx"
    ]
  }

  dynamic "labels" {
    for_each = local.nginx_labels

    content {
      label = labels.key
      value = labels.value
    }
  }
}
