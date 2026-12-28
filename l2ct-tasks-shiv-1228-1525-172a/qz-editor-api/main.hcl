resource "lab" "l2ct" {
  title       = "qz-editor"
  description = "l2ct-tasks fixture qz-editor. Generated; do not edit by hand."
  layout      = resource.layout.main
  settings {
    timelimit {
      duration = "45m"
    }
  }
  content {
    chapter "main" {
      title = "Quizzes"
      page "e03" {
        title     = "QZ-E03 true or false kept"
        reference = resource.page.e03
      }
      page "e04" {
        title     = "QZ-E04 renamed quiz"
        reference = resource.page.e04
      }
      page "e05" {
        title     = "QZ-E05 task and quiz with one name"
        reference = resource.page.e05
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

resource "page" "e03" {
  title = "QZ-E03 true or false kept"
  file  = "instructions/e03.md"
  activities = {
    e03 = resource.quiz.e03
  }
}

resource "page" "e04" {
  title = "QZ-E04 renamed quiz"
  file  = "instructions/e04.md"
  activities = {
    e04 = resource.quiz.e04
  }
}

resource "page" "e05" {
  title = "QZ-E05 task and quiz with one name"
  file  = "instructions/e05.md"
  activities = {
    e05 = resource.task.e05
  }
}

resource "quiz" "e03" {
  questions = [
    resource.true_false_question.e03tf,
    resource.single_choice_question.e03s,
  ]
}

resource "true_false_question" "e03tf" {
  question = "The Moon orbits the Earth."
  answer   = true
}

resource "single_choice_question" "e03s" {
  question    = "Which season comes after winter?"
  answer      = "spring"
  distractors = ["autumn", "summer"]
}

resource "quiz" "e04" {
  questions = [
    resource.single_choice_question.e04s,
  ]
}

resource "single_choice_question" "e04s" {
  question    = "Which day comes after Monday?"
  answer      = "Tuesday"
  distractors = ["Sunday", "Friday"]
}

resource "task" "e05" {
  description = "QZ-E05 task e05: its check always passes"
  config {
    target = resource.container.c1
  }
  condition "c1" {
    description = "always passes"
    check {
      script = "scripts/e05_check.sh"
    }
  }
}
