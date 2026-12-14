
output "container_id" {
  description = "Docker container ID"
  value       = docker_container.web.id
}

output "container_name" {
  description = "Docker container name"
  value       = docker_container.web.name
}

output "website_url" {
  description = "URL of the deployed website"
  value       = "http://localhost:${var.host_port}"
}
