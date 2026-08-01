terraform {
  backend "s3" {
    bucket         = "richa-sre-playground-tfstate-2026"
    key            = "sre-playground/terraform.tfstate"
    region         = "us-east-2"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
