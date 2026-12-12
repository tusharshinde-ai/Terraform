# Region

#provider "aws" {

# region = "ap-south-1"

#}

# Key Pair

resource aws_key_pair my_key {
  key_name = "id_ed25519"
  public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDcHtCyi0Uf3kmpamjvu26MB5mNA6/cuYzhkV688P0NM ubuntu@ip-172-31-4-116"

}

# Default VPC

resource "aws_default_vpc" "default" {
}

# Security Group

resource "aws_security_group" "my_sg" {

name = "terra-sg"
vpc_id = aws_default_vpc.default.id  # interpolation

}

resource "aws_vpc_security_group_ingress_rule" "allow_http" {

security_group_id = aws_security_group.my_sg.id
cidr_ipv4 = aws_default_vpc.default.cidr_block
from_port = 80
ip_protocol = "tcp"
to_port = 80
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic" {
security_group_id = aws_security_group.my_sg.id
cidr_ipv4 = "0.0.0.0/0"
ip_protocol = "-1" # sementically equivalent to all ports
}

# EC instance

resource aws_instance my_instance {

  tags = {
    name = "terra-auto-instance"  # instance name
  }
  ami = "ami-02254f23edf01d2b6" # OS AMI ID
  instance_type = "t3.micro" # Instance Type
  key_name = "linux"
  vpc_security_group_ids = [aws_security_group.my_sg.id] # VPC and security Groups

  # root storage (EBS)
  root_block_device {
    volume_size = 8
    volume_type = "gp3"
  }

}

resource "aws_ec2_instance_state" "stop_instance" {
  instance_id = aws_instance.my_instance.id
  state = "running" 
}




