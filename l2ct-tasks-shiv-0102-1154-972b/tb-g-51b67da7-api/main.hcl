resource "lab" "l2ct" {
  title       = "tb-main"
  description = "l2ct-tasks fixture tb-main (layouts and tabs). Generated; do not edit by hand."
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
        title     = "Default layout"
        reference = resource.page.p01
      }
      page "p02" {
        title     = "Wide layout"
        layout    = resource.layout.wide
        reference = resource.page.p02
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
    tab "web" {
      title  = "Web app"
      target = resource.service.web
      active = true
    }
    tab "notes" {
      target = resource.note.notes
    }
    tab "console" {
      target = resource.terminal.console
    }
  }
}

resource "layout" "wide" {
  column {
    width = "20"
    instructions {}
  }
  column {
    width = "30"
    tab "shell" {
      title  = "Shell"
      target = resource.terminal.shell
      active = true
    }
    tab "shell2" {
      title     = "Second shell"
      target    = resource.terminal.shell2
      active    = true
      closeable = true
    }
  }
  column {
    width = "50"
    row {
      height = "60"
      tab "notes" {
        target = resource.note.notes
      }
      tab "web" {
        title  = "Web app"
        target = resource.service.web
      }
    }
    row {
      height = "40"
      tab "hidden" {
        title   = "Hidden shell"
        target  = resource.terminal.shell3
        visible = false
        movable = false
      }
      tab "extra" {
        title  = "Extra shell"
        target = resource.terminal.shell4
        active = true
      }
    }
  }
}

resource "terminal" "shell" {
  target = resource.container.c1
}

resource "terminal" "console" {
  target = resource.container.c1
}

resource "terminal" "shell2" {
  target = resource.container.c1
}

resource "terminal" "shell3" {
  target = resource.container.c1
}

resource "terminal" "shell4" {
  target = resource.container.c1
}

resource "service" "web" {
  target = resource.container.c1
  port   = 8080
}

resource "note" "notes" {
  file = "notes/notes.md"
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
  title = "Default layout"
  file  = "instructions/p01.md"
}

resource "page" "p02" {
  title = "Wide layout"
  file  = "instructions/p02.md"
}

resource "layout" "grid" {
  column {
    row {
      column {
        instructions {
          title = ["grid"]
        }
        tab "grid-col" {
          target = resource.terminal.shell2
        }
      }
      tab "grid-row" {
        target = resource.terminal.console
      }
    }
    tab "grid" {
      target = resource.terminal.shell
    }
  }
}
