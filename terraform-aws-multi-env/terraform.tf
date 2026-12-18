terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }

/*
backend "s3" {
    bucket       = "remote-backend-12122026"
    key          = "terraform.tfstate"
    encrypt      = true
    use_lockfile = true
    region       = "ap-south-1"
  }
*/
}
