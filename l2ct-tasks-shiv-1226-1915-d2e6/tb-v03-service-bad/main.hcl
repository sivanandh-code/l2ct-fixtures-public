resource "lab" "l2ct" {
  title       = "tb-v03-service-bad"
  description = "l2ct-tasks fixture tb-v03-service-bad (layouts and tabs). Generated; do not edit by hand."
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
    tab "port0" {
      title  = "Port 0"
      target = resource.service.port0
    }
    tab "port70000" {
      title  = "Port 70000"
      target = resource.service.port70000
    }
    tab "pathx" {
      title  = "Path x"
      target = resource.service.pathx
    }
  }
}

resource "terminal" "shell" {
  target = resource.container.c1
}

resource "service" "port0" {
  target = resource.container.c1
  port   = 0
}

resource "service" "port70000" {
  target = resource.container.c1
  port   = 70000
}

resource "service" "pathx" {
  target = resource.container.c1
  port   = 8080
  path   = "x"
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
