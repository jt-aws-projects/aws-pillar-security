terraform {
  required_version = ">= 1.14.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket         = "tf-state-949474132570"
    key            = "02-security/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-lock"
    encrypt        = true
    profile        = "management"
  }
}

provider "aws" {
  region  = var.aws_region
  profile = "management"

  assume_role {
    role_arn = "arn:aws:iam::229789308590:role/OrganizationAccountAccessRole"
  }
}
