resource "lab" "l2ct" {
  title       = "tb-editor"
  description = "l2ct-tasks fixture tb-editor (layouts and tabs). Generated; do not edit by hand."
  layout      = resource.layout.e01_git
  settings {
    timelimit {
      duration = "45m"
    }
  }
  content {
    chapter "editor" {
      title = "Editor"
      page "e01" {
        title     = "UI layout"
        reference = resource.page.e01
      }
      page "e02" {
        title     = "Flags"
        layout    = resource.layout.e02_flags
        reference = resource.page.e02
      }
      page "e03" {
        title     = "Untitled tab"
        layout    = resource.layout.e03_untitled
        reference = resource.page.e03
      }
      page "e04" {
        title     = "Three columns"
        layout    = resource.layout.e04_three
        reference = resource.page.e04
      }
      page "e05" {
        title     = "Instructions after a tab"
        layout    = resource.layout.e05_order
        reference = resource.page.e05
      }
    }
  }
}

resource "layout" "e01_git" {
  column {
    width = "50"
    instructions {}
  }
  column {
    width = "50"
    tab "shell" {
      title  = "shell"
      target = resource.terminal.shell
    }
  }
}

resource "layout" "e02_flags" {
  column {
    width = "40"
    instructions {}
  }
  column {
    width = "60"
    tab "fl1" {
      title     = "Flag one"
      target    = resource.terminal.fl1
      closeable = true
    }
    tab "fl2" {
      title  = "Flag two"
      target = resource.terminal.fl2
      active = true
    }
    tab "fl3" {
      title   = "Flag three"
      target  = resource.terminal.fl3
      visible = false
    }
    tab "fl4" {
      title   = "Flag four"
      target  = resource.terminal.fl4
      movable = false
    }
  }
}

resource "layout" "e03_untitled" {
  column {
    width = "50"
    instructions {}
  }
  column {
    width = "50"
    tab "untitled" {
      target = resource.terminal.untitled
    }
    tab "titled" {
      title  = "Titled shell"
      target = resource.terminal.titled
    }
  }
}

resource "layout" "e04_three" {
  column {
    instructions {}
  }
  column {
    tab "xone" {
      title  = "X one"
      target = resource.terminal.xone
    }
  }
  column {
    tab "xtwo" {
      title  = "X two"
      target = resource.terminal.xtwo
    }
  }
}

resource "layout" "e05_order" {
  column {
    width = "50"
    tab "before" {
      title  = "Before shell"
      target = resource.terminal.before
    }
    instructions {}
  }
  column {
    width = "50"
    tab "other" {
      title  = "Other shell"
      target = resource.terminal.other
    }
  }
}

resource "terminal" "shell" {
  target = resource.container.c1
}

resource "terminal" "fl1" {
  target = resource.container.c1
}

resource "terminal" "fl2" {
  target = resource.container.c1
}

resource "terminal" "fl3" {
  target = resource.container.c1
}

resource "terminal" "fl4" {
  target = resource.container.c1
}

resource "terminal" "untitled" {
  target = resource.container.c1
}

resource "terminal" "titled" {
  target = resource.container.c1
}

resource "terminal" "xone" {
  target = resource.container.c1
}

resource "terminal" "xtwo" {
  target = resource.container.c1
}

resource "terminal" "before" {
  target = resource.container.c1
}

resource "terminal" "other" {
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

resource "page" "e01" {
  title = "UI layout"
  file  = "instructions/e01.md"
}

resource "page" "e02" {
  title = "Flags"
  file  = "instructions/e02.md"
}

resource "page" "e03" {
  title = "Untitled tab"
  file  = "instructions/e03.md"
}

resource "page" "e04" {
  title = "Three columns"
  file  = "instructions/e04.md"
}

resource "page" "e05" {
  title = "Instructions after a tab"
  file  = "instructions/e05.md"
}
