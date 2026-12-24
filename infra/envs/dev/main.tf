data "aws_availability_zones" "available" {
  state = "available"
}

module "vpc" {
  source = "../../modules/vpc"

  name       = "${var.project}-${var.environment}-vpc"
  cidr_block = "10.0.0.0/16"
  azs        = slice(data.aws_availability_zones.available.names, 0, 2)
}
