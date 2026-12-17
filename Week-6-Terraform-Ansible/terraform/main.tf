terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

module "docker_server" {
  source = "./modules/docker-server"

  container_name = var.container_name
  image_name     = var.image_name
  external_port  = var.external_port
}
