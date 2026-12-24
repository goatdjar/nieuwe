module "vpc" {
  source = "../../modules/vpc"

  name       = "${var.project}-${var.environment}-vpc"
  cidr_block = "10.0.0.0/16"
  azs        = ["us-east-1a", "us-east-1b"]
}
