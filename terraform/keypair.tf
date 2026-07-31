resource "aws_key_pair" "sre_key" {
  key_name   = "sre-playground-key"
  public_key = file("~/.ssh/sre-playground-key.pub")
}
