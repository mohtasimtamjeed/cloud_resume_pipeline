terraform {
  backend "s3" {
    bucket         = "ayondkhan-tfstate-bucket"
    key            = "resume/terraform.tfstate"
    region         = "eu-central-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}