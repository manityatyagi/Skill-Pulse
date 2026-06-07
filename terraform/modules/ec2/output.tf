output "instance_public_ip" {
    value = aws_instance.my_instance.public_ip
}

output "instance_private_ip" {
   value = aws_instance.my_instance.private_ip
}

output "ec2_env" {
    value = var.environment
}

output "region" {
    value = var.aws_region
}