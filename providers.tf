provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "nieuwe"
      Environment = "dev"
      ManagedBy   = "OpenTofu"
      Repository  = "goatdjar/nieuwe"
    }
  }
}
