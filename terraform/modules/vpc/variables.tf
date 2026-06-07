variable "aws_region" {
    description = "it is the aws region for the vpc"
    type = string
}

variable "environment" {
    description = "it is the environment for the vpc"
    type = string
}

variable "vpc_cidr" {
    description = "it is the cidr block for the vpc"
    type = string
}