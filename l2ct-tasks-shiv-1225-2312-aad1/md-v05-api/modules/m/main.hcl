variable "greeting" {
  type    = "string"
  default = "md-default"
}

output "greeting" {
  value = variable.greeting
}
