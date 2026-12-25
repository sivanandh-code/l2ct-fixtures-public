resource "lab" "l2ct" {
  title       = "qz-v04-mapped-no-tag"
  description = "l2ct-tasks fixture qz-v04-mapped-no-tag. Generated; do not edit by hand."
  layout      = resource.layout.main
  content {
    chapter "main" {
      title = "Quizzes"
      page "v04" {
        title     = "QZ-V04"
        reference = resource.page.v04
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

resource "page" "v04" {
  title = "QZ-V04"
  file  = "instructions/v04.md"
  activities = {
    v04 = resource.quiz.v04
  }
}

resource "quiz" "v04" {
  questions = [
    resource.single_choice_question.v04_single,
  ]
}

resource "single_choice_question" "v04_single" {
  question    = "Which number is four?"
  answer      = "4"
  distractors = ["1", "2"]
}
