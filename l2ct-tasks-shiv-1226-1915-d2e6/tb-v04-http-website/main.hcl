resource "lab" "l2ct" {
  title       = "tb-v04-http-website"
  description = "l2ct-tasks fixture tb-v04-http-website (layouts and tabs). Generated; do not edit by hand."
  layout      = resource.layout.main
  settings {
    timelimit {
      duration = "45m"
    }
  }
  content {
    chapter "main" {
      title = "Layouts"
      page "p01" {
        title     = "Step 1"
        reference = resource.page.p01
      }
    }
  }
}

resource "layout" "main" {
  column {
    width = "40"
    instructions {}
  }
  column {
    width = "60"
    tab "shell" {
      title  = "Shell"
      target = resource.terminal.shell
    }
    tab "site" {
      title  = "Site"
      target = resource.external_website.site
    }
  }
}

resource "terminal" "shell" {
  target = resource.container.c1
}

resource "external_website" "site" {
  url = "http://example.com"
}

resource "network" "net" {
  subnet = "10.0.0.0/24"
}

resource "container" "c1" {
  image {
    name = "ubuntu:24.04"
  }
  network {
    id = resource.network.net.meta.id
  }
}

resource "page" "p01" {
  title = "Step 1"
  file  = "instructions/p01.md"
}
