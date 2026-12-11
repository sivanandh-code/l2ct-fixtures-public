resource "container" "workstation" {
  image {
    name = "ubuntu:24.04"
  }
}

# The one difference: the page cleanup timeout comes from a variable whose default is 60m.
variable "page_cleanup_timeout" {
  default = "60m"
}

resource "page" "p01" {
  title = "Page one"
  file  = "instructions/p01.md"

  cleanup {
    script  = "scripts/page-cleanup.sh"
    target  = resource.container.workstation
    timeout = variable.page_cleanup_timeout
  }
}

resource "lab" "main" {
  title       = "PE65 page cleanup timeout from a variable"
  description = "A page cleanup timeout above the 15m cap, set through a variable."

  content {
    chapter "c01" {
      title = "Chapter one"

      page "p01" {
        reference = resource.page.p01
      }
    }
  }
}
