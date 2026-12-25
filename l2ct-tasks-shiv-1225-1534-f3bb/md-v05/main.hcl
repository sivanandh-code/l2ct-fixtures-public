resource "lab" "l2ct" {
  title       = "md-v05"
  description = "l2ct-tasks fixture md-v05. Generated; do not edit by hand."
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
    }
  }
}

resource "layout" "main" {
  column {
    width = "100"
    instructions {}
  }
}

resource "page" "p01" {
  title = "Step 1"
  file  = "instructions/p01.md"
}

module "m" {
  source = "./modules/m"

  variables = {
    greeting = "md-passed"
  }
}

output "m_missing" {
  value = module.m.output.nope
}
