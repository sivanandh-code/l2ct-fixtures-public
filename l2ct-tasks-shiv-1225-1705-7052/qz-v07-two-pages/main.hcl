resource "lab" "l2ct" {
  title       = "qz-v07-two-pages"
  description = "l2ct-tasks fixture qz-v07-two-pages. Generated; do not edit by hand."
  layout      = resource.layout.main
  content {
    chapter "main" {
      title = "Quizzes"
      page "shared1" {
        title     = "QZ-V07 page 1"
        reference = resource.page.shared1
      }
      page "shared2" {
        title     = "QZ-V07 page 2"
        reference = resource.page.shared2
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

resource "page" "shared1" {
  title = "QZ-V07 page 1"
  file  = "instructions/shared1.md"
  activities = {
    shared = resource.quiz.shared
  }
}

resource "page" "shared2" {
  title = "QZ-V07 page 2"
  file  = "instructions/shared2.md"
  activities = {
    shared = resource.quiz.shared
  }
}

resource "quiz" "shared" {
  questions = [
    resource.single_choice_question.v07_single,
  ]
}

resource "single_choice_question" "v07_single" {
  question    = "Which colour is grass?"
  answer      = "green"
  distractors = ["red", "blue"]
}
