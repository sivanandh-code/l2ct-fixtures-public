resource "external_certificate" "tls" {
  private_key {
    contents = "FAKEKEY"
  }
}
