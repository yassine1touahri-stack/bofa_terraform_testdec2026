terraform {
  backend "s3" {
    bucket = "ashutoshh-tf-test-bucket"
    key = "yassine-remote/terraform.tfstate"
    encrypt = true
    region = "ap-south-1"
    use_lockfile = true
  }
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.74.0"
    }
  }
}

provider "aws" {
  # Configuration options
  #region = "us-east-2"
  region =  var.cloud_region #calling variable name
}
