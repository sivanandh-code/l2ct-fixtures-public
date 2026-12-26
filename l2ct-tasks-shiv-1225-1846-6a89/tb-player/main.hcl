resource "lab" "l2ct" {
  title       = "tb-player"
  description = "l2ct-tasks fixture tb-player (layouts and tabs). Generated; do not edit by hand."
  layout      = resource.layout.p01_active
  settings {
    timelimit {
      duration = "45m"
    }
  }
  content {
    chapter "player" {
      title = "Player"
      page "p01" {
        title     = "Active tabs"
        layout    = resource.layout.p01_active
        reference = resource.page.p01
      }
      page "p02" {
        title     = "Closed tabs"
        layout    = resource.layout.p02_hidden
        reference = resource.page.p02
      }
      page "p03" {
        title     = "Close buttons"
        layout    = resource.layout.p03_close
        reference = resource.page.p03
      }
      page "p04" {
        title     = "Tab links"
        layout    = resource.layout.p04_links
        reference = resource.page.p04
      }
      page "p05" {
        title     = "Nested columns"
        layout    = resource.layout.p05_nested
        reference = resource.page.p05
      }
    }
  }
}

resource "layout" "p01_active" {
  column {
    width = "25"
    instructions {}
  }
  column {
    width = "25"
    tab "ac1" {
      title  = "Alpha"
      target = resource.terminal.ac1
    }
    tab "ac2" {
      title  = "Beta"
      target = resource.terminal.ac2
      active = true
    }
    tab "ac3" {
      title  = "Gamma"
      target = resource.terminal.ac3
    }
  }
  column {
    width = "25"
    tab "nc1" {
      title  = "Nu"
      target = resource.terminal.nc1
    }
    tab "nc2" {
      title  = "Xi"
      target = resource.terminal.nc2
    }
    tab "nc3" {
      title  = "Omicron"
      target = resource.terminal.nc3
    }
  }
  column {
    width = "25"
    row {
      height = "50"
      tab "ar1" {
        title  = "Delta"
        target = resource.terminal.ar1
      }
      tab "ar2" {
        title  = "Epsilon"
        target = resource.terminal.ar2
        active = true
      }
      tab "ar3" {
        title  = "Zeta"
        target = resource.terminal.ar3
      }
    }
    row {
      height = "50"
      tab "nr1" {
        title  = "Eta"
        target = resource.terminal.nr1
      }
      tab "nr2" {
        title  = "Theta"
        target = resource.terminal.nr2
      }
      tab "nr3" {
        title  = "Iota"
        target = resource.terminal.nr3
      }
    }
  }
}

resource "layout" "p02_hidden" {
  column {
    width = "40"
    instructions {}
  }
  column {
    width = "30"
    tab "solo" {
      title   = "Solo log"
      target  = resource.terminal.solo
      visible = false
    }
  }
  column {
    width = "30"
    tab "shown" {
      title  = "Shown shell"
      target = resource.terminal.shown
    }
    tab "parked" {
      title   = "Parked shell"
      target  = resource.terminal.parked
      visible = false
    }
  }
}

resource "layout" "p03_close" {
  column {
    width = "40"
    instructions {}
  }
  column {
    width = "60"
    tab "keep" {
      title     = "Keep shell"
      target    = resource.terminal.keep
      closeable = false
    }
    tab "closable" {
      title     = "Closable shell"
      target    = resource.terminal.closable
      closeable = true
    }
    tab "plain" {
      title  = "Plain shell"
      target = resource.terminal.plain
    }
  }
}

resource "layout" "p04_links" {
  column {
    width = "40"
    instructions {}
  }
  column {
    width = "30"
    tab "lk1" {
      title  = "First shell"
      target = resource.terminal.lk1
    }
    tab "lk2" {
      title  = "Second shell"
      target = resource.terminal.lk2
    }
  }
  column {
    width = "30"
    tab "lk3" {
      title     = "Third shell"
      target    = resource.terminal.lk3
      closeable = true
    }
  }
}

resource "layout" "p05_nested" {
  column {
    width = "40"
    instructions {}
  }
  column {
    width = "60"
    row {
      height = "50"
      column {
        width = "30"
        tab "left" {
          title  = "Left shell"
          target = resource.terminal.left
        }
      }
      column {
        width = "70"
        tab "right" {
          title  = "Right shell"
          target = resource.terminal.right
        }
      }
    }
    row {
      height = "50"
      tab "bottom" {
        title  = "Bottom shell"
        target = resource.terminal.bottom
      }
    }
  }
}

resource "terminal" "ac1" {
  target = resource.container.c1
}

resource "terminal" "ac2" {
  target = resource.container.c1
}

resource "terminal" "ac3" {
  target = resource.container.c1
}

resource "terminal" "nc1" {
  target = resource.container.c1
}

resource "terminal" "nc2" {
  target = resource.container.c1
}

resource "terminal" "nc3" {
  target = resource.container.c1
}

resource "terminal" "ar1" {
  target = resource.container.c1
}

resource "terminal" "ar2" {
  target = resource.container.c1
}

resource "terminal" "ar3" {
  target = resource.container.c1
}

resource "terminal" "nr1" {
  target = resource.container.c1
}

resource "terminal" "nr2" {
  target = resource.container.c1
}

resource "terminal" "nr3" {
  target = resource.container.c1
}

resource "terminal" "solo" {
  target = resource.container.c1
}

resource "terminal" "shown" {
  target = resource.container.c1
}

resource "terminal" "parked" {
  target = resource.container.c1
}

resource "terminal" "keep" {
  target = resource.container.c1
}

resource "terminal" "closable" {
  target = resource.container.c1
}

resource "terminal" "plain" {
  target = resource.container.c1
}

resource "terminal" "lk1" {
  target = resource.container.c1
}

resource "terminal" "lk2" {
  target = resource.container.c1
}

resource "terminal" "lk3" {
  target = resource.container.c1
}

resource "terminal" "left" {
  target = resource.container.c1
}

resource "terminal" "right" {
  target = resource.container.c1
}

resource "terminal" "bottom" {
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

resource "page" "p01" {
  title = "Active tabs"
  file  = "instructions/p01.md"
}

resource "page" "p02" {
  title = "Closed tabs"
  file  = "instructions/p02.md"
}

resource "page" "p03" {
  title = "Close buttons"
  file  = "instructions/p03.md"
}

resource "page" "p04" {
  title = "Tab links"
  file  = "instructions/p04.md"
}

resource "page" "p05" {
  title = "Nested columns"
  file  = "instructions/p05.md"
}
