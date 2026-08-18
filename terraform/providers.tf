terraform {
    required_version = ">= 1.5.0"
    required_providers {
        aws = {
            source = "hashicorp/aws"
            veresion = "~> 5.0"
        }
    }
}
provider "aws" {
    region = var.aws_region
}