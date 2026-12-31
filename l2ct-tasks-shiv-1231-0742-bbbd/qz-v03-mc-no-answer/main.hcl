resource "lab" "l2ct" {
  title       = "qz-v03-mc-no-answer"
  description = "l2ct-tasks fixture qz-v03-mc-no-answer. Generated; do not edit by hand."
  layout      = resource.layout.main
  content {
    chapter "main" {
      title = "Quizzes"
      page "v03" {
        title     = "QZ-V03"
        reference = resource.page.v03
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

resource "page" "v03" {
  title = "QZ-V03"
  file  = "instructions/v03.md"
  activities = {
    v03 = resource.quiz.v03
  }
}

resource "quiz" "v03" {
  questions = [
    resource.multiple_choice_question.v03_multi,
  ]
}

resource "multiple_choice_question" "v03_multi" {
  question    = "Select every vowel."
  answer      = []
  distractors = ["b", "c"]
}
