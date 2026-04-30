terraform {
  backend "s3" {
    bucket = "terraformb20-ds-bucket"
    key    = "basic.tf"
    region = "ap-south-2"
  }
}

provider "aws" {
  region = "ap-south-2"
}
