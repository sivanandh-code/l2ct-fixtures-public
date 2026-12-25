output "web_name" {
  description = "Runtime name of the module's container"
  value       = resource.container.web.container_name
}

output "greeting" {
  value = variable.greeting
}

output "color" {
  value = variable.color
}
