resource "container" "workstation" {
  image {
    name = "ubuntu:24.04"
  }
}

resource "page" "p01" {
  title = "Page one"
  file  = "instructions/p01.md"

  # The one difference: the path has a hyphen, the real file has an underscore.
  setup {
    script = "scripts/page-setup.sh"
    target = resource.container.workstation
  }
}

resource "lab" "main" {
  title       = "PE65 page setup typo"
  description = "A page setup block names a script file that is not in the lab."

  content {
    chapter "c01" {
      title = "Chapter one"

      page "p01" {
        reference = resource.page.p01
      }
    }
  }
}
