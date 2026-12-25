resource "lab" "l2ct" {
  title       = "md-main"
  description = "l2ct-tasks fixture md-main. Generated; do not edit by hand."
  layout      = resource.layout.main
  settings {
    timelimit {
      duration = "45m"
    }
  }
  content {
    chapter "main" {
      title = "Modules"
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
      page "p04" {
        title     = "Step 4"
        reference = resource.page.p04
      }
      page "p05" {
        title     = "Step 5"
        reference = resource.page.p05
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

  environment = {
    MD_WEB      = module.app.output.web_name
    MD_GREETING = module.app.output.greeting
    MD_COLOR    = module.app.output.color
  }
}

module "app" {
  source = "./modules/app"

  variables = {
    greeting   = "md-passed-r01"
    network_id = resource.network.net.meta.id
  }
}

module "off" {
  source = "./modules/off"
  disabled = true

  variables = {
    network_id = resource.network.net.meta.id
  }
}

resource "page" "p01" {
  title = "Step 1"
  file  = "instructions/p01.md"
  activities = {
    t01 = resource.task.md_b00
  }
}

resource "page" "p02" {
  title = "Step 2"
  file  = "instructions/p02.md"
  activities = {
    t02 = resource.task.md_r01_control
  }
}

resource "page" "p03" {
  title = "Step 3"
  file  = "instructions/p03.md"
  activities = {
    t03 = resource.task.md_r01
  }
}

resource "page" "p04" {
  title = "Step 4"
  file  = "instructions/p04.md"
  activities = {
    t04 = resource.task.md_r02_control
  }
}

resource "page" "p05" {
  title = "Step 5"
  file  = "instructions/p05.md"
  activities = {
    t05 = resource.task.md_r02
  }
}

resource "task" "md_b00" {
  description = "MD-B00 the local module's container exists (its output reaches c1)"
  config {
    target = resource.container.c1
    failure_exit_codes = [1]
  }
  condition "c1" {
    description = "MD-B00 the local module's container exists (its output reaches c1)"
    check {
      script = "scripts/md_b00.sh"
      failure_message = "MD-B00: module.app.output.web_name did not reach c1 (the module's container was not created, or its output was not passed)"
    }
    solve {
      script = "scripts/ok.sh"
    }
  }
}

resource "task" "md_r01_control" {
  description = "MD-R01 control: a module default reaches c1 through an output"
  config {
    target = resource.container.c1
    failure_exit_codes = [1]
  }
  condition "c1" {
    description = "MD-R01 control: a module default reaches c1 through an output"
    check {
      script = "scripts/md_r01_control.sh"
      failure_message = "MD-R01 control: c1 does not see 'md-default-color' (module output route not working: R01 cannot be judged)"
    }
    solve {
      script = "scripts/ok.sh"
    }
  }
}

resource "task" "md_r01" {
  description = "MD-R01 the variable value passed to the module is used"
  config {
    target = resource.container.c1
    failure_exit_codes = [1]
  }
  condition "c1" {
    description = "MD-R01 the variable value passed to the module is used"
    check {
      script = "scripts/md_r01.sh"
      failure_message = "MD-R01: c1 does not see the passed value 'md-passed-r01' (the module used another value)"
    }
    solve {
      script = "scripts/ok.sh"
    }
  }
}

resource "task" "md_r02_control" {
  description = "MD-R02 control: the enabled module's container resolves by alias"
  config {
    target = resource.container.c1
    failure_exit_codes = [1]
  }
  condition "c1" {
    description = "MD-R02 control: the enabled module's container resolves by alias"
    check {
      script = "scripts/md_r02_control.sh"
      failure_message = "MD-R02 control: 'md-web' does not resolve (aliases not usable here: R02 cannot be judged)"
    }
    solve {
      script = "scripts/ok.sh"
    }
  }
}

resource "task" "md_r02" {
  description = "MD-R02 the disabled module has no container"
  config {
    target = resource.container.c1
    failure_exit_codes = [1]
  }
  condition "c1" {
    description = "MD-R02 the disabled module has no container"
    check {
      script = "scripts/md_r02.sh"
      failure_message = "MD-R02: 'md-ghost' resolves: a container of the disabled module exists"
    }
    solve {
      script = "scripts/ok.sh"
    }
  }
}
