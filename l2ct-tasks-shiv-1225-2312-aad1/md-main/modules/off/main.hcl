# module "off" is used with disabled = true: this container must never exist (M/ai/resources/module.md:21)
variable "network_id" {
  default = ""
}

resource "container" "ghost" {
  image {
    name = "ubuntu:24.04"
  }
  network {
    id      = variable.network_id
    aliases = ["md-ghost"]
  }
}
