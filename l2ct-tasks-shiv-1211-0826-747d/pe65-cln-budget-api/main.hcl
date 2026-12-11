resource "container" "workstation" {
  image {
    name = "ubuntu:24.04"
  }
}

# p01: two cleanups of 7m each = 14m (under the 15m page cleanup cap, even summed).
resource "page" "p01" {
  title = "Page one"
  file  = "instructions/p01.md"

  cleanup {
    script  = "scripts/page-cleanup-a.sh"
    target  = resource.container.workstation
    timeout = "7m"
  }

  cleanup {
    script  = "scripts/page-cleanup-b.sh"
    target  = resource.container.workstation
    timeout = "7m"
  }
}

# p02: one cleanup of 8m, the largest single block but not the costliest page.
resource "page" "p02" {
  title = "Page two"
  file  = "instructions/p02.md"

  cleanup {
    script  = "scripts/page2-cleanup.sh"
    target  = resource.container.workstation
    timeout = "8m"
  }
}

resource "lab" "main" {
  title       = "PE65 cleanup budget"
  description = "Lab cleanup 7m plus the costliest page (7m + 7m) adds up to 21m."

  cleanup {
    script  = "scripts/lab-cleanup.sh"
    target  = resource.container.workstation
    timeout = "7m"
  }

  content {
    chapter "c01" {
      title = "Chapter one"

      page "p01" {
        reference = resource.page.p01
      }

      page "p02" {
        reference = resource.page.p02
      }
    }
  }
}
