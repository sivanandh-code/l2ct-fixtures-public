resource "lab" "l2ct" {
  title       = "md-min"
  description = "l2ct-tasks fixture md-min. Generated; do not edit by hand."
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

output "m_greeting" {
  value = module.m.output.greeting
}
