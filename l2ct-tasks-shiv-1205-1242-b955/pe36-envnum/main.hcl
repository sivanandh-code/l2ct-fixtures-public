resource "container" "ubuntu" {
  image {
    name = "ubuntu:24.04"
  }
}

resource "task" "pe36_envnum" {
  description = "PE36 number in environment"

  config {
    target = resource.container.ubuntu
    environment = {
      PE36_PORT = 8080
    }
  }

  condition "c1" {
    description = "always passes"

    check {
      script          = "scripts/check.sh"
      failure_message = "not yet"
    }
  }
}
