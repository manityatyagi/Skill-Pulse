module "ec2" {
    source = "./modules/ec2"

    aws_region = "us-east-1"
    environment = "dev"
    ami = "ami-091138d0f0d41ff90"
    instance_type = "t3.micro"
    vpc_id = module.vpc.vpc_id
}

module "vpc" {
    source = "./modules/vpc"

    environment = module.ec2.ec2_env
    aws_region = module.ec2.region
    vpc_cidr = "10.0.0.0/16"
}