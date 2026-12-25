# the module's own container: on the lab's network (id passed in), alias md-web, the passed greeting in its environment
resource "container" "web" {
  image {
    name = "ubuntu:24.04"
  }
  network {
    id      = variable.network_id
    aliases = ["md-web"]
  }

  environment = {
    MD_GREETING = variable.greeting
  }
}
