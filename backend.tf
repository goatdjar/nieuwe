terraform {
  backend "s3" {
    bucket = "org-tfstate-dev-851307004751"
    key = "terraform/state"
    region = "ap-southeast-1"
    encrypt = true
  }
}
