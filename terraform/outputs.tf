output "container_name" {
  description = "Name of the deployed Docker container"
  value       = docker_container.nginx.name
}

output "container_id" {
  description = "ID of the Docker container"
  value       = docker_container.nginx.id
}

output "container_image" {
  description = "Docker image used by the container"
  value       = docker_image.nginx.name
}

output "application_url" {
  description = "URL to access the Nginx application"
  value       = "http://localhost:${var.host_port}"
}