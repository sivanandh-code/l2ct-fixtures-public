resource "task" "t1" {
  description     = "Create the file the check looks for."
  success_message = "Well done."

  condition "running" {
    description = "The file exists."

    check {
      script          = "scripts/task/t1/running_check0.sh"
      failure_message = "The file is not there yet."
    }
  }
}
