variable "image_name" {
  description = "Name of the Docker Image"
  type        = string
  default     = "terraform-nginx"
}

variable "image_tag" {
  description = "version tag of Docker Image"
  type        = string
  default     = "1.0.0"
}

variable "container_name" {
  description = "Namw od Docker container"
  type        = string
  default     = "terraform-nginx-container"
}

variable "host_port" {
  description = "Port exposed on host machine"
  type        = number
  default     = 8080
}

variable "container_port" {
  description = "Port exposed inside the container"
  type        = number
  default     = 80
}