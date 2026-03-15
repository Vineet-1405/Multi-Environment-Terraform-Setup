terraform {
  backend "s3" {
    bucket         = "vineet-terraform-remote-state-bucket"
    key            = "stage/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-lock"
    encrypt        = true
  }
}
