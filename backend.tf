terraform {
  backend "s3" {
    bucket       = "nieuwe-tofu-state-851307004751"
    key          = "dev/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true   # native S3 locking — requires OpenTofu >= 1.10
  }
}
