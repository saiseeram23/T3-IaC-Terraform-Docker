# Create Docker Image
resource "docker_image" "nginx" {
  name = "${var.image_name}:${var.image_tag}"
  build {
    context    = "${path.module}/../application"
    dockerfile = "Dockerfile"
  }
  keep_locally = true
}

# Create Docker Container
resource "docker_container" "nginx" {
  name  = var.container_name
  image = docker_image.nginx.image_id
  ports {
    internal = var.container_port
    external = var.host_port
  }
  restart = "unless-stopped"
}