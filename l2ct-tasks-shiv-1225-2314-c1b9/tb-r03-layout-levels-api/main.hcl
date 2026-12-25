resource "lab" "l2ct" {
  title       = "tb-r03-layout-levels"
  description = "l2ct-tasks fixture tb-r03-layout-levels (layouts and tabs). Generated; do not edit by hand."
  layout      = resource.layout.lab_level
  settings {
    timelimit {
      duration = "45m"
    }
  }
  content {
    chapter "c1" {
      title  = "Chapter one"
      layout = resource.layout.chapter_level
      page "p1" {
        title     = "Page layout"
        layout    = resource.layout.page_level
        reference = resource.page.p1
      }
      page "p2" {
        title     = "Chapter layout"
        reference = resource.page.p2
      }
    }
    chapter "c2" {
      title = "Chapter two"
      page "p3" {
        title     = "Lab layout"
        reference = resource.page.p3
      }
    }
  }
}

resource "layout" "lab_level" {
  column {
    width = "50"
    instructions {}
  }
  column {
    width = "50"
    tab "shell" {
      title  = "Shell"
      target = resource.terminal.shell
    }
  }
}

resource "layout" "chapter_level" {
  column {
    width = "30"
    instructions {}
  }
  column {
    width = "70"
    tab "shell" {
      title  = "Shell"
      target = resource.terminal.shell
    }
  }
}

resource "layout" "page_level" {
  column {
    width = "20"
    instructions {}
  }
  column {
    width = "30"
    tab "shell" {
      title  = "Shell"
      target = resource.terminal.shell
    }
  }
  column {
    width = "50"
    tab "shell2" {
      title  = "Second shell"
      target = resource.terminal.shell2
    }
  }
}

resource "terminal" "shell" {
  target = resource.container.c1
}

resource "terminal" "shell2" {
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
}

resource "page" "p1" {
  title = "Page layout"
  file  = "instructions/p1.md"
}

resource "page" "p2" {
  title = "Chapter layout"
  file  = "instructions/p2.md"
}

resource "page" "p3" {
  title = "Lab layout"
  file  = "instructions/p3.md"
}
