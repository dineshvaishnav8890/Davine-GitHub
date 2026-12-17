resource "docker_image" "ubuntu" {
  name         = var.image_name
  keep_locally = true
}

resource "docker_container" "ubuntu_server" {
  name    = var.container_name
  image   = docker_image.ubuntu.image_id
  command = ["sleep", "infinity"]

  ports {
    internal = 80
    external = var.external_port
  }

  ports {
    internal = 22
    external = 2222
  }
}
