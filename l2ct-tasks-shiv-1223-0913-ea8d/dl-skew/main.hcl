resource "lab" "l2ct" {
  title       = "dl-skew"
  description = "l2ct-tasks fixture dl-skew. Generated; do not edit by hand."
  layout      = resource.layout.main
  settings {
    timelimit {
      duration = "45m"
    }
  }
  content {
    chapter "main" {
      title = "Tasks"
      page "p01" {
        title     = "Step 1 (v2)"
        reference = resource.page.p01
      }
      page "p03" {
        title     = "Step 3 (v2)"
        reference = resource.page.p03
      }
      page "p04" {
        title     = "Step 4 (v2)"
        reference = resource.page.p04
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
}

resource "page" "p01" {
  title = "Step 1 (v2)"
  file  = "instructions/p01.md"
  activities = {
    t01 = resource.task.l103_keep
  }
}

resource "page" "p03" {
  title = "Step 3 (v2)"
  file  = "instructions/p03.md"
  activities = {
    t03 = resource.task.l102_new
  }
}

resource "page" "p04" {
  title = "Step 4 (v2)"
  file  = "instructions/p04.md"
  activities = {
    t04 = resource.task.l104_last
  }
}

resource "task" "l103_keep" {
  description = "L103 completed before the new version is published"
  config {
    target = resource.container.c1
  }
  condition "c1" {
    description = "passes"
    check {
      script = "scripts/ok.sh"
    }
    solve {
      script = "scripts/ok.sh"
    }
  }
}

resource "task" "l102_new" {
  description = "L102 this task is RENAMED in v2 (l102_old -> l102_new) - v2"
  config {
    target = resource.container.c1
  }
  condition "c1" {
    description = "v2 check"
    check {
      script = "scripts/l102_v2.sh"
      failure_message = "L102-VERSION-2: the new version's check ran"
    }
    solve {
      script = "scripts/ok.sh"
    }
  }
}

resource "task" "l104_last" {
  description = "L104 the last task: can the learner finish?"
  config {
    target = resource.container.c1
  }
  condition "c1" {
    description = "passes"
    check {
      script = "scripts/ok.sh"
    }
    solve {
      script = "scripts/ok.sh"
    }
  }
}
