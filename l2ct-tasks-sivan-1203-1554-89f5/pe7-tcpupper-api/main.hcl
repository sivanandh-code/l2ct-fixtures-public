resource "container" "ubuntu" {
  image {
    name = "ubuntu:24.04"
  }
}

# PE7.10: the ONE difference from a valid lab: two external ingresses with
# protocol "TCP" (upper case) that both claim public port 9443.
resource "external_ingress" "web_a" {
  target = resource.container.ubuntu
  port {
    target   = 8443
    public   = 9443
    protocol = "TCP"
  }
}

resource "external_ingress" "web_b" {
  target = resource.container.ubuntu
  port {
    target   = 8444
    public   = 9443
    protocol = "TCP"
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
  title       = "PE7 upper-case protocol"
  description = "Validation case PE7.10"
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
