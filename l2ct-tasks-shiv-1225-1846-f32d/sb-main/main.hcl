resource "lab" "l2ct" {
  title       = "sb-main"
  description = "l2ct-tasks fixture sb-main. Generated; do not edit by hand."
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
      page "p02" {
        title     = "Step 2"
        reference = resource.page.p02
      }
      page "p03" {
        title     = "Step 3"
        reference = resource.page.p03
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
  subnet = "10.5.0.0/24"
}

resource "container" "c1" {
  image {
    name = "ubuntu:24.04"
  }
  network {
    id = resource.network.net.meta.id
  }
  environment = {
    L2CT_SB_ENV = "sb-r04-value"
  }
  command = ["sleep", "86399"]
}

resource "container" "c2" {
  image {
    name = "ubuntu:24.04"
  }
  network {
    id = resource.network.net.meta.id
  }
  resources {
    cpu    = 500
    memory = 256
  }
}

resource "page" "p01" {
  title = "Step 1"
  file  = "instructions/p01.md"
  activities = {
    t01 = resource.task.sb_r04
  }
}

resource "page" "p02" {
  title = "Step 2"
  file  = "instructions/p02.md"
  activities = {
    t02 = resource.task.sb_r05
  }
}

resource "page" "p03" {
  title = "Step 3"
  file  = "instructions/p03.md"
  activities = {
    t03 = resource.task.sb_r06
  }
}

resource "task" "sb_r04" {
  description = "SB-R04: the container's environment and command are visible inside it"
  config {
    target = resource.container.c1
    failure_exit_codes = [1]
  }
  condition "c1" {
    description = "environment L2CT_SB_ENV is visible"
    check {
      script = "scripts/sb_r04_env.sh"
      failure_message = "SB-R04-ENV: the environment value set on container c1 is not visible inside it"
    }
    solve {
      script = "scripts/noop.sh"
    }
  }
  condition "c2" {
    description = "the command 'sleep 86399' runs"
    check {
      script = "scripts/sb_r04_cmd.sh"
      failure_message = "SB-R04-CMD: the command set on container c1 does not run inside it"
    }
    solve {
      script = "scripts/noop.sh"
    }
  }
}

resource "task" "sb_r05" {
  description = "SB-R05: two containers on one network reach each other by name"
  config {
    target = resource.container.c1
    failure_exit_codes = [1]
  }
  condition "c1" {
    description = "c1 reaches c2.net.sandbox.internal"
    check {
      script = "scripts/sb_r05_c1_to_c2.sh"
      failure_message = "SB-R05-C1: container c1 cannot reach c2.net.sandbox.internal"
    }
    solve {
      script = "scripts/noop.sh"
    }
  }
  condition "c2" {
    description = "c2 reaches c1.net.sandbox.internal"
    config {
      target = resource.container.c2
      failure_exit_codes = [1]
    }
    check {
      script = "scripts/sb_r05_c2_to_c1.sh"
      failure_message = "SB-R05-C2: container c2 cannot reach c1.net.sandbox.internal"
    }
    solve {
      script = "scripts/noop.sh"
    }
  }
}

resource "task" "sb_r06" {
  description = "SB-R06: resources.memory = 256 is the container's memory limit"
  config {
    target = resource.container.c2
    failure_exit_codes = [1]
  }
  condition "c1" {
    description = "the memory limit is 256 MB"
    check {
      script = "scripts/sb_r06_mem.sh"
      failure_message = "SB-R06-MEM: the memory limit of container c2 is not the 256 MB it sets"
    }
    solve {
      script = "scripts/noop.sh"
    }
  }
}
