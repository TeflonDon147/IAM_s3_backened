terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "3.6.3"
    }
    time = {
      source  = "hashicorp/time"
      version = "0.12.1"
    }
  }
  backend "s3" {
    bucket         = "maya-diana-bucket"
    key            = "iam/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "teflon_lock"
  }
}

resource "time_sleep" "sleep" {
  create_duration = "30s"
}