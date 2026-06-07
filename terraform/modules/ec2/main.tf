resource "aws_key_pair" "my_key_pair" {
    key_name = "${var.environment}-ec2"
    public_key = file("${path.root}/keys/project-ec2.pub")
}

resource "aws_security_group" "my_sg" {
    name = "${var.environment}-sg"
    description = "Allow access to ssh , http , https and port 8080"
    vpc_id = var.vpc_id
    
    ingress {
        description = "Allow ssh"
        from_port = 22
        to_port = 22
        cidr_blocks = ["0.0.0.0/0"]
        protocol = "tcp"
    }

    ingress {
       description = "Allow http"
       from_port = 80
       to_port = 80
       cidr_blocks = ["0.0.0.0/0"]
       protocol = "tcp"
    }

    ingress {
        description = "Allow https"
        from_port = 443
        to_port = 443
        cidr_blocks = ["0.0.0.0/0"]
        protocol = "tcp"
    }

    ingress {
        description = "Allow port 8080"
        from_port = 8080
        to_port = 8080
        cidr_blocks = ["0.0.0.0/0"]
        protocol = "tcp"
    }

    egress {
       from_port = 0
       to_port = 0
       cidr_blocks = ["0.0.0.0/0"]
       protocol = "-1"  
    }
}

resource "aws_instance" "my_instance" {
    ami = var.ami
    instance_type = var.instance_type
    key_name = aws_key_pair.my_key_pair.key_name
    vpc_security_group_ids = [ aws_security_group.my_sg.id ]

    tags = {
        Name = "${var.environment}-ec2"
    }

    root_block_device {
        volume_size = var.environment == "prod" ? 13 : 10
        volume_type = "gp3"
    }
}