variable "greeting" {
  type    = "string"
  default = "md-default"
}

output "greeting" {
  value = variable.greeting
}

variable "port" {
  type    = "number"
  default = "x"
}
