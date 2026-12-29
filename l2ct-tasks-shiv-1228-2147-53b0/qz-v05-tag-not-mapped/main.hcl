resource "lab" "l2ct" {
  title       = "qz-v05-tag-not-mapped"
  description = "l2ct-tasks fixture qz-v05-tag-not-mapped. Generated; do not edit by hand."
  layout      = resource.layout.main
  content {
    chapter "main" {
      title = "Quizzes"
      page "v05" {
        title     = "QZ-V05"
        reference = resource.page.v05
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

resource "page" "v05" {
  title = "QZ-V05"
  file  = "instructions/v05.md"
  activities = {
    v05 = resource.quiz.v05
  }
}

resource "quiz" "v05" {
  questions = [
    resource.single_choice_question.v05_single,
  ]
}

resource "single_choice_question" "v05_single" {
  question    = "Which number is five?"
  answer      = "5"
  distractors = ["1", "2"]
}
