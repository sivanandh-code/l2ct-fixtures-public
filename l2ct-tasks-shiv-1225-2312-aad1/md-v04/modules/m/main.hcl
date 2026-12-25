resource "container" "web" {
  image {
    name = "ubuntu:24.04"
  }
}

output "web_name" {
  value = resource.container.web.container_name
}
