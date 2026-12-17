
variable "container_name" {
  description = "Name of the Ubuntu container"
  type        = string
  default     = "week6-ubuntu-server"
}

variable "image_name" {
  description = "Ubuntu Docker image"
  type        = string
  default     = "ubuntu:24.04"
}

variable "external_port" {
  description = "External port for the web server"
  type        = number
  default     = 8080
}
