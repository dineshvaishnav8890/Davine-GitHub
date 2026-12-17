output "container_name" {
  value = module.docker_server.container_name
}

output "container_id" {
  value = module.docker_server.container_id
}

output "web_server_port" {
  value = module.docker_server.web_server_port
}
