resource "lab" "l2ct" {
  title       = "qz-v01-attempts"
  description = "l2ct-tasks fixture qz-v01-attempts. Generated; do not edit by hand."
  layout      = resource.layout.main
  content {
    chapter "main" {
      title = "Quizzes"
      page "v01" {
        title     = "QZ-V01"
        reference = resource.page.v01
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

resource "page" "v01" {
  title = "QZ-V01"
  file  = "instructions/v01.md"
  activities = {
    v01 = resource.quiz.v01
  }
}

resource "quiz" "v01" {
  questions = [
    resource.single_choice_question.v01_single,
  ]
  attempts = -2
}

resource "single_choice_question" "v01_single" {
  question    = "Which number is one?"
  answer      = "1"
  distractors = ["2", "3"]
}
