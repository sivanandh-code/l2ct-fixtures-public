resource "lab" "l2ct" {
  title       = "sb-r03-health-never"
  description = "l2ct-tasks fixture sb-r03-health-never. Generated; do not edit by hand."
  layout      = resource.layout.main
  settings {
    timelimit {
      duration = "45m"
    }
  }
  content {
    chapter "main" {
      title = "Sandbox"
      page "p01" {
        title     = "Step 1"
        reference = resource.page.p01
      }
    }
  }
}

resource "layout" "main" {
  column {
    width = "50"
    instructions {}
  }
  column {
    width = "50"
    tab "terminal" {
      title  = "Terminal"
      target = resource.terminal.shell
    }
  }
}

resource "terminal" "shell" {
  target = resource.container.c1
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
  health_check {
    timeout = "20s"
    exec {
      command = ["/bin/false"]
    }
  }
}

resource "page" "p01" {
  title = "Step 1"
  file  = "instructions/p01.md"
}
