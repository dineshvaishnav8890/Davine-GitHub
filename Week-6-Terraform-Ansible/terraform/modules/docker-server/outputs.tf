output "container_name" {
  value = docker_container.ubuntu_server.name
}

output "container_id" {
  value = docker_container.ubuntu_server.id
}

output "web_server_port" {
  value = var.external_port
}
