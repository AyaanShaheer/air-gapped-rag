variable "aws_region" {
    description = "The AWS region to deploy into"
    default = "us-east-1"
}

variable "vpc_cidr" {
    description = "CIDR block for the AIR-Gapped VPC"
    default = "10.0.0.0/16"
}
