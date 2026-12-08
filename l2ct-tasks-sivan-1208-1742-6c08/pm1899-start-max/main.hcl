resource "layout" "default" {
  column {
    slug  = "instructions"
    width = 40

    tab {
      slug  = "instructions"
      type  = "instructions"
      title = "Instructions"
    }
  }
}

resource "lab" "main" {
  title       = "Start script timeout above the maximum"
  description = "One start script whose timeout is 31m, above the documented maximum of 30m."
  layout      = resource.layout.default

  content {
    title = "Start script timeout"

    chapter "__default" {
      title = "Chapter"

      page "intro" {
        reference = resource.page.intro
      }
    }
  }

  start {
    script  = "scripts/lab/main/start0.sh"
    timeout = "31m"
  }
}
