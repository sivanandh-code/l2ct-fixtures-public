resource "lab" "main" {
  title       = "G1888 user-set hostname"
  description = "external_ingress with the computed hostname set by the author"

  settings {
    theme = "modern-dark"
  }

  layout = resource.layout.default

  content {
    chapter "chapter_one" {
      title = "Chapter One"

      page "page_one" {
        reference = resource.page.page_one
      }
    }
  }
}

resource "layout" "default" {
  column {
    tab "shell" {
      title  = "Shell"
      target = resource.terminal.shell
    }
  }
}

resource "page" "page_one" {
  title = "Page One"
  file  = "instructions/page01.md"
}

resource "terminal" "shell" {
  target = resource.container.shell
  shell  = "/bin/bash"
}

resource "container" "shell" {
  network {
    id = resource.network.main
  }

  image {
    name = "ubuntu:24.04"
  }
}

resource "network" "main" {
  subnet = "10.0.0.0/16"
}

resource "external_ingress" "web" {
  name     = "web"
  hostname = "evil.example.com"
  target   = resource.container.shell

  port {
    public   = 8080
    local    = 80
    protocol = "tcp"
  }
}
