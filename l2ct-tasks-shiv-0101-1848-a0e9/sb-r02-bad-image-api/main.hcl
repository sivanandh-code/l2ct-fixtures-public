resource "lab" "l2ct" {
  title       = "sb-r02-bad-image"
  description = "l2ct-tasks fixture sb-r02-bad-image. Generated; do not edit by hand."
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
  target = resource.container.bad
}

resource "network" "net" {
  subnet = "10.0.0.0/24"
}

resource "container" "bad" {
  image {
    name = "ubuntu:l2ct-no-such-tag-0"
  }
  network {
    id = resource.network.net.meta.id
  }
}

resource "page" "p01" {
  title = "Step 1"
  file  = "instructions/p01.md"
}
