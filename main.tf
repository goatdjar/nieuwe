resource "aws_s3_bucket" "test_bucket" {
  bucket = "org-test-bucket-004751"
  force_destroy = true
}
