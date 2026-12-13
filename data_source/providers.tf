terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.70.0"
    }
  }

#backend "s3" {
#  bucket = "ai-powered-devops-remote-state"
#  key = "terraform.tfstate"
#  region = "us-west-2"
#  use_lockfile = true
#}
}

provider "aws" {

  region = "us-west-2"

}