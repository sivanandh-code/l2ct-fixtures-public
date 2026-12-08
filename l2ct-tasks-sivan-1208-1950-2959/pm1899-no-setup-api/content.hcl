resource "page" "intro" {
  title = "Intro"
  file  = "instructions/p01.md"

  activities = {
    t1 = resource.task.t1
  }
}
