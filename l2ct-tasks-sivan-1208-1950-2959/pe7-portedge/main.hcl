resource "container" "ubuntu" {
  image {
    name = "ubuntu:24.04"
  }
}

# PE7.11: the ONE difference from a valid lab: ingress web_a uses public ports
# 8000 and 8080; ingress web_b also claims 8080, the last port of web_a's span.
resource "external_ingress" "web_a" {
  target = resource.container.ubuntu
  port {
    target   = 3000
    public   = 8000
    protocol = "tcp"
  }
  port {
    target   = 3080
    public   = 8080
    protocol = "tcp"
  }
}

resource "external_ingress" "web_b" {
  target = resource.container.ubuntu
  port {
    target   = 4080
    public   = 8080
    protocol = "tcp"
  }
}

resource "terminal" "shell" {
  target = resource.container.ubuntu
}

resource "layout" "single" {
  column {
    tab "shell" {
      target = resource.terminal.shell
    }
  }
  column {
    instructions {}
  }
}

resource "task" "t1" {
  description = "Create the marker file"
  config {
    target = resource.container.ubuntu
  }
  condition "marker" {
    description = "The marker file exists"
    check {
      script          = "scripts/check.sh"
      failure_message = "The marker file is missing"
    }
  }
}

resource "page" "p01" {
  title = "Page one"
  file  = "instructions/p01.md"
  activities = {
    t1 = resource.task.t1
  }
}

resource "lab" "main" {
  title       = "PE7 shared edge port"
  description = "Validation case PE7.11"
  layout      = resource.layout.single
  content {
    chapter "c1" {
      title = "Chapter one"
      page "p01" {
        reference = resource.page.p01
      }
    }
  }
}
