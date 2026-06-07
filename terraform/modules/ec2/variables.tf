variable "aws_region" {
    description = "it is the region for the ec2 instance"
    type = string
}

variable "environment" {
    description = "it is the environment of the ec2 instance"
    type = string
}

variable "ami" {
    description = "it is the ami for the ec2 instance"
    type = string
}

variable "instance_type" {
    description = "it is the instance type of the ec2 instance"
    type = string
}

variable "vpc_id" {
    description = "it is the vpc id of the ec2 instance"
    type = string
}
