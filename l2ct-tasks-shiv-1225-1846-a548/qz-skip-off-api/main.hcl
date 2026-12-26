resource "lab" "l2ct" {
  title       = "qz-skip-off"
  description = "l2ct-tasks fixture qz-skip-off. Generated; do not edit by hand."
  layout      = resource.layout.main
  settings {
    skipping_enabled = false
    timelimit {
      duration = "45m"
    }
  }
  content {
    chapter "main" {
      title = "Quizzes"
      page "r07" {
        title     = "QZ-R07 skipping off"
        reference = resource.page.r07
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
}

resource "page" "r07" {
  title = "QZ-R07 skipping off"
  file  = "instructions/r07.md"
  activities = {
    r07 = resource.quiz.r07
  }
}

resource "quiz" "r07" {
  questions = [
    resource.single_choice_question.r07_single,
  ]
  attempts = 1
}

resource "single_choice_question" "r07_single" {
  question    = "Which planet has rings that are easy to see?"
  answer      = "Saturn"
  distractors = ["Mars", "Venus"]
}
