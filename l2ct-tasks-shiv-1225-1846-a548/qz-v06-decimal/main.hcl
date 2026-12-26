resource "lab" "l2ct" {
  title       = "qz-v06-decimal"
  description = "l2ct-tasks fixture qz-v06-decimal. Generated; do not edit by hand."
  layout      = resource.layout.main
  settings {
    timelimit {
      duration = "45m"
    }
  }
  content {
    chapter "main" {
      title = "Quizzes"
      page "v06" {
        title     = "QZ-V06 decimal answer"
        reference = resource.page.v06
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

resource "page" "v06" {
  title = "QZ-V06 decimal answer"
  file  = "instructions/v06.md"
  activities = {
    v06 = resource.quiz.v06
  }
}

resource "quiz" "v06" {
  questions = [
    resource.numeric_answer_question.v06_numeric,
  ]
}

resource "numeric_answer_question" "v06_numeric" {
  question = "What is seven divided by two?"
  answer   = 3.5
}
