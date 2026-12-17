variable "container_name" {
  type    = string
  default = "week6-ubuntu-server"
}

variable "image_name" {
  type    = string
  default = "ubuntu:24.04"
}

variable "external_port" {
  type    = number
  default = 8080
}
