# Data sources allow you to communicate with external API's to retrieve data from other sources

terraform {
  required_version = ">=1.7.0, <2.0.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }

  }
}
provider "aws" {
  region = "us-east-1"

}
# Fetching data from an AMI in a different region 
