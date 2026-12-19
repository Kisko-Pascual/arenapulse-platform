resource "docker_image" "nginx" {
  name         = var.nginx_image
  keep_locally = true
}
