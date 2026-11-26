terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "3.6.3"
    }
  }
  backend "s3" {
    bucket = "maya-diana-bucket"
    key    = "iam/terraform.tfstate"
    region = "us-east-1"
  }
}