resource "lab" "l2ct" {
  title       = "qz-main"
  description = "l2ct-tasks fixture qz-main. Generated; do not edit by hand."
  layout      = resource.layout.main
  settings {
    timelimit {
      duration = "45m"
    }
  }
  content {
    chapter "main" {
      title = "Quizzes"
      page "b00" {
        title     = "QZ-B00 baseline"
        reference = resource.page.b00
      }
      page "r09" {
        title     = "QZ-R09 submit after completed"
        reference = resource.page.r09
      }
      page "r02case" {
        title     = "QZ-R02 text answer, exact off, letter case"
        reference = resource.page.r02case
      }
      page "r02space" {
        title     = "QZ-R02 text answer, exact off, spaces"
        reference = resource.page.r02space
      }
      page "r02on" {
        title     = "QZ-R02 text answer, exact on"
        reference = resource.page.r02on
      }
      page "r03" {
        title     = "QZ-R03 multiple choice"
        reference = resource.page.r03
      }
      page "r05zero" {
        title     = "QZ-R05 unlimited attempts (unset)"
        reference = resource.page.r05zero
      }
      page "r05neg" {
        title     = "QZ-R05 unlimited attempts (-1)"
        reference = resource.page.r05neg
      }
      page "r01" {
        title     = "QZ-R01 one wrong answer"
        reference = resource.page.r01
      }
      page "r06" {
        title     = "QZ-R06 one question per submit"
        reference = resource.page.r06
      }
      page "r04" {
        title     = "QZ-R04 two attempts"
        reference = resource.page.r04
      }
      page "r10off" {
        title     = "QZ-R10 hints off"
        reference = resource.page.r10off
      }
      page "r10on" {
        title     = "QZ-R10 hints on"
        reference = resource.page.r10on
      }
      page "r08" {
        title     = "QZ-R08 every question kind"
        reference = resource.page.r08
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

resource "page" "b00" {
  title = "QZ-B00 baseline"
  file  = "instructions/b00.md"
  activities = {
    b00 = resource.quiz.b00
  }
}

resource "page" "r09" {
  title = "QZ-R09 submit after completed"
  file  = "instructions/r09.md"
  activities = {
    r09 = resource.quiz.r09
  }
}

resource "page" "r02case" {
  title = "QZ-R02 text answer, exact off, letter case"
  file  = "instructions/r02case.md"
  activities = {
    r02case = resource.quiz.r02case
  }
}

resource "page" "r02space" {
  title = "QZ-R02 text answer, exact off, spaces"
  file  = "instructions/r02space.md"
  activities = {
    r02space = resource.quiz.r02space
  }
}

resource "page" "r02on" {
  title = "QZ-R02 text answer, exact on"
  file  = "instructions/r02on.md"
  activities = {
    r02on = resource.quiz.r02on
  }
}

resource "page" "r03" {
  title = "QZ-R03 multiple choice"
  file  = "instructions/r03.md"
  activities = {
    r03 = resource.quiz.r03
  }
}

resource "page" "r05zero" {
  title = "QZ-R05 unlimited attempts (unset)"
  file  = "instructions/r05zero.md"
  activities = {
    r05zero = resource.quiz.r05zero
  }
}

resource "page" "r05neg" {
  title = "QZ-R05 unlimited attempts (-1)"
  file  = "instructions/r05neg.md"
  activities = {
    r05neg = resource.quiz.r05neg
  }
}

resource "page" "r01" {
  title = "QZ-R01 one wrong answer"
  file  = "instructions/r01.md"
  activities = {
    r01 = resource.quiz.r01
  }
}

resource "page" "r06" {
  title = "QZ-R06 one question per submit"
  file  = "instructions/r06.md"
  activities = {
    r06 = resource.quiz.r06
  }
}

resource "page" "r04" {
  title = "QZ-R04 two attempts"
  file  = "instructions/r04.md"
  activities = {
    r04 = resource.quiz.r04
  }
}

resource "page" "r10off" {
  title = "QZ-R10 hints off"
  file  = "instructions/r10off.md"
  activities = {
    r10off = resource.quiz.r10off
  }
}

resource "page" "r10on" {
  title = "QZ-R10 hints on"
  file  = "instructions/r10on.md"
  activities = {
    r10on = resource.quiz.r10on
  }
}

resource "page" "r08" {
  title = "QZ-R08 every question kind"
  file  = "instructions/r08.md"
  activities = {
    r08 = resource.quiz.r08
  }
}

resource "quiz" "b00" {
  questions = [
    resource.single_choice_question.b00_single,
    resource.text_answer_question.b00_text,
  ]
}

resource "single_choice_question" "b00_single" {
  question    = "Which command prints the current folder?"
  answer      = "pwd"
  distractors = ["ls", "cd"]
}

resource "text_answer_question" "b00_text" {
  question = "Type the name of the planet we live on."
  answer   = "Earth"
}

resource "quiz" "r09" {
  questions = [
    resource.single_choice_question.r09_single,
  ]
}

resource "single_choice_question" "r09_single" {
  question    = "Which shell command changes the folder?"
  answer      = "cd"
  distractors = ["ls", "pwd"]
}

resource "quiz" "r02case" {
  questions = [
    resource.text_answer_question.r02case_text,
  ]
}

resource "text_answer_question" "r02case_text" {
  question = "Type the capital of France (letter case does not matter)."
  answer   = "Paris"
  exact    = false
}

resource "quiz" "r02space" {
  questions = [
    resource.text_answer_question.r02space_text,
  ]
}

resource "text_answer_question" "r02space_text" {
  question = "Type the capital of France (spaces around it do not matter)."
  answer   = "Paris"
  exact    = false
}

resource "quiz" "r02on" {
  questions = [
    resource.text_answer_question.r02on_text,
  ]
}

resource "text_answer_question" "r02on_text" {
  question = "Type the capital of France exactly as the atlas writes it."
  answer   = "Paris"
  exact    = true
}

resource "quiz" "r03" {
  questions = [
    resource.multiple_choice_question.r03_multi,
  ]
}

resource "multiple_choice_question" "r03_multi" {
  question    = "Select every even number."
  answer      = ["2", "4", "6"]
  distractors = ["1", "3"]
}

resource "quiz" "r05zero" {
  questions = [
    resource.single_choice_question.r05zero_single,
  ]
}

resource "single_choice_question" "r05zero_single" {
  question    = "Which planet is closest to the Sun?"
  answer      = "Mercury"
  distractors = ["Venus", "Mars"]
}

resource "quiz" "r05neg" {
  questions = [
    resource.single_choice_question.r05neg_single,
  ]
  attempts = -1
}

resource "single_choice_question" "r05neg_single" {
  question    = "Which planet is the largest?"
  answer      = "Jupiter"
  distractors = ["Saturn", "Earth"]
}

resource "quiz" "r01" {
  questions = [
    resource.single_choice_question.r01_single,
  ]
}

resource "single_choice_question" "r01_single" {
  question    = "Which animal says moo?"
  answer      = "cow"
  distractors = ["dog", "cat"]
}

resource "quiz" "r06" {
  questions = [
    resource.single_choice_question.r06_single,
    resource.numeric_answer_question.r06_numeric,
  ]
}

resource "single_choice_question" "r06_single" {
  question    = "Which fruit is yellow?"
  answer      = "banana"
  distractors = ["apple", "grape"]
}

resource "numeric_answer_question" "r06_numeric" {
  question = "How many legs does a spider have?"
  answer   = 8
}

resource "quiz" "r04" {
  questions = [
    resource.single_choice_question.r04_single,
  ]
  attempts = 2
}

resource "single_choice_question" "r04_single" {
  question    = "Which ocean is the largest?"
  answer      = "Pacific"
  distractors = ["Atlantic", "Indian"]
}

resource "quiz" "r10off" {
  questions = [
    resource.single_choice_question.r10off_single,
  ]
  show_hints = false
}

resource "single_choice_question" "r10off_single" {
  question    = "Which gas do plants take in?"
  answer      = "carbon dioxide"
  distractors = ["oxygen", "helium"]
  hints       = ["It is written CO2.", "People breathe it out."]
}

resource "quiz" "r10on" {
  questions = [
    resource.single_choice_question.r10on_single,
  ]
  show_hints = true
}

resource "single_choice_question" "r10on_single" {
  question    = "Which metal is liquid at room temperature?"
  answer      = "mercury"
  distractors = ["iron", "gold"]
  hints       = ["Old thermometers held it.", "Its symbol is Hg."]
}

resource "quiz" "r08" {
  questions = [
    resource.single_choice_question.r08_single,
    resource.multiple_choice_question.r08_multi,
    resource.text_answer_question.r08_text,
    resource.numeric_answer_question.r08_numeric,
    resource.true_false_question.r08_tf,
    resource.fill_in_the_blanks_question.r08_blanks,
    resource.match_question.r08_match,
    resource.sequence_question.r08_seq,
  ]
}

resource "single_choice_question" "r08_single" {
  question    = "Which protocol fetches web pages?"
  answer      = "HTTP"
  distractors = ["SMTP", "FTP", "SSH"]
}

resource "multiple_choice_question" "r08_multi" {
  question    = "Select every prime number."
  answer      = ["2", "3", "5"]
  distractors = ["4", "9"]
}

resource "text_answer_question" "r08_text" {
  question = "Type the colour of a clear daytime sky."
  answer   = "blue"
}

resource "numeric_answer_question" "r08_numeric" {
  question = "How many days are in a week?"
  answer   = 7
}

resource "true_false_question" "r08_tf" {
  question = "Water boils at 100 degrees Celsius at sea level."
  answer   = true
}

resource "fill_in_the_blanks_question" "r08_blanks" {
  question = "The {BLANK} command lists files and {BLANK} prints the folder."
  answer   = ["ls", "pwd"]
}

resource "match_question" "r08_match" {
  question = "Match each country to its capital."
  answer = {
    France = "Paris"
    Japan  = "Tokyo"
    Kenya  = "Nairobi"
    Peru   = "Lima"
    Spain  = "Madrid"
  }
}

resource "sequence_question" "r08_seq" {
  question = "Put the number words in increasing order."
  answer   = ["one", "two", "three", "four", "five"]
}

resource "single_choice_question" "grid" {
  answer      = "pwd"
  distractors = ["ls"]
  question    = "Which command prints the current folder?"
  tags        = "grid"
}
