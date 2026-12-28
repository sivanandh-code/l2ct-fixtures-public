resource "lab" "l2ct" {
  title       = "qz-player"
  description = "l2ct-tasks fixture qz-player. Generated; do not edit by hand."
  layout      = resource.layout.main
  settings {
    timelimit {
      duration = "45m"
    }
  }
  content {
    chapter "main" {
      title = "Quizzes"
      page "p01" {
        title     = "QZ-P01 reload with one right answer"
        reference = resource.page.p01
      }
      page "p02" {
        title     = "QZ-P02 fill in the blanks"
        reference = resource.page.p02
      }
      page "p03" {
        title     = "QZ-P03 numeric field cleared"
        reference = resource.page.p03
      }
      page "p04" {
        title     = "QZ-P04 tags shown as text"
        reference = resource.page.p04
      }
      page "p05" {
        title     = "QZ-P05 multiple choice after a reload"
        reference = resource.page.p05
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

resource "page" "p01" {
  title = "QZ-P01 reload with one right answer"
  file  = "instructions/p01.md"
  activities = {
    p01 = resource.quiz.p01
  }
}

resource "page" "p02" {
  title = "QZ-P02 fill in the blanks"
  file  = "instructions/p02.md"
  activities = {
    p02 = resource.quiz.p02
  }
}

resource "page" "p03" {
  title = "QZ-P03 numeric field cleared"
  file  = "instructions/p03.md"
  activities = {
    p03 = resource.quiz.p03
  }
}

resource "page" "p04" {
  title = "QZ-P04 tags shown as text"
  file  = "instructions/p04.md"
  activities = {
    p04 = resource.quiz.p04
  }
}

resource "page" "p05" {
  title = "QZ-P05 multiple choice after a reload"
  file  = "instructions/p05.md"
  activities = {
    p05 = resource.quiz.p05
  }
}

resource "quiz" "p01" {
  questions = [
    resource.single_choice_question.p01_single,
    resource.text_answer_question.p01_text,
  ]
}

resource "single_choice_question" "p01_single" {
  question    = "Which command shows the date?"
  answer      = "date"
  distractors = ["time", "now"]
}

resource "text_answer_question" "p01_text" {
  question = "Type the opposite of cold."
  answer   = "hot"
}

resource "quiz" "p02" {
  questions = [
    resource.fill_in_the_blanks_question.p02_blanks,
  ]
}

resource "fill_in_the_blanks_question" "p02_blanks" {
  question = "The {BLANK} command copies files and {BLANK} moves them."
  answer   = ["cp", "mv"]
}

resource "quiz" "p03" {
  questions = [
    resource.numeric_answer_question.p03_numeric,
  ]
}

resource "numeric_answer_question" "p03_numeric" {
  question = "How many wheels does a bicycle have?"
  answer   = 2
}

resource "quiz" "p04" {
  questions = [
    resource.single_choice_question.p04_single,
  ]
}

resource "single_choice_question" "p04_single" {
  question    = "Pick the option <b>x</b> exactly as written."
  answer      = "<b>x</b>"
  distractors = ["plain x", "<i>y</i>"]
}

resource "quiz" "p05" {
  questions = [
    resource.multiple_choice_question.p05_multi,
  ]
}

resource "multiple_choice_question" "p05_multi" {
  question    = "Select every colour."
  answer      = ["red", "blue"]
  distractors = ["dog", "cat"]
}
