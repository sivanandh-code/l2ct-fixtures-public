resource "lab" "l2ct" {
  title       = "qz-v02-question-count"
  description = "l2ct-tasks fixture qz-v02-question-count. Generated; do not edit by hand."
  layout      = resource.layout.main
  content {
    chapter "main" {
      title = "Quizzes"
      page "v02" {
        title     = "QZ-V02"
        reference = resource.page.v02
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

resource "page" "v02" {
  title = "QZ-V02"
  file  = "instructions/v02.md"
  activities = {
    v02 = resource.quiz.v02
  }
}

resource "quiz" "v02" {
  questions = [
    resource.single_choice_question.v02_single,
  ]
  question_count = -1
}

resource "single_choice_question" "v02_single" {
  question    = "Which number is two?"
  answer      = "2"
  distractors = ["1", "3"]
}
