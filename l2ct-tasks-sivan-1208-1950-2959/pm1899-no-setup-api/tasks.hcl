resource "task" "t1" {
  description     = "Create the file the check looks for."
  success_message = "Well done."

  condition "running" {
    description = "The file exists."

    # The file this setup names is deliberately NOT in the lab: that is the
    # single deviation this case is about.
    setup {
      script = "scripts/setup-missing.sh"
    }

    check {
      script          = "scripts/task/t1/running_check0.sh"
      failure_message = "The file is not there yet."
    }
  }
}
