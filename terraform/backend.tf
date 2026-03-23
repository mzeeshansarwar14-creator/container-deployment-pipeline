terraform {
  backend "s3" {
    bucket = "zeeshan-bucket-test-6296"
    key    = "gitlab-ci/terraform.tfstate"
    region = "ap-south-1"
  }
}