resource "lab" "l2ct" {
  title       = "md-v03"
  description = "l2ct-tasks fixture md-v03. Generated; do not edit by hand."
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
  source = "../../outside"

  variables = {
    greeting = "md-passed"
  }
}
