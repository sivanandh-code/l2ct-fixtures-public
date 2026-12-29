resource "lab" "l2ct" {
  title       = "sb-r01-vm-disk"
  description = "l2ct-tasks fixture sb-r01-vm-disk. Generated; do not edit by hand."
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
  target = resource.vm.v1
}

resource "network" "net" {
  subnet = "10.0.0.0/24"
}

resource "vm" "v1" {
  image {
    name = "ubuntu:24.04"
  }
  resources {
    cpu    = 1
    memory = 1024
  }
  network {
    id = resource.network.net.meta.id
  }
  disk {
    destination = "/data"
    size        = "20G"
  }
}

resource "page" "p01" {
  title = "Step 1"
  file  = "instructions/p01.md"
}
