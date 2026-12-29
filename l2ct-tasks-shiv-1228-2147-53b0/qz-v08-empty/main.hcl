resource "lab" "l2ct" {
  title       = "qz-v08-empty"
  description = "l2ct-tasks fixture qz-v08-empty. Generated; do not edit by hand."
  layout      = resource.layout.main
  settings {
    timelimit {
      duration = "45m"
    }
  }
  content {
    chapter "main" {
      title = "Quizzes"
      page "v08" {
        title     = "QZ-V08 quiz with no questions"
        reference = resource.page.v08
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

resource "page" "v08" {
  title = "QZ-V08 quiz with no questions"
  file  = "instructions/v08.md"
  activities = {
    v08 = resource.quiz.v08
  }
}

resource "quiz" "v08" {
  questions = []
}
