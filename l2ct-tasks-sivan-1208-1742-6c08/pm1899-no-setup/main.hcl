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
  title       = "Condition setup script file missing"
  description = "The task condition names a setup script that is not in the lab."
  layout      = resource.layout.default

  content {
    title = "Missing setup script"

    chapter "__default" {
      title = "Chapter"

      page "intro" {
        reference = resource.page.intro
      }
    }
  }
}
