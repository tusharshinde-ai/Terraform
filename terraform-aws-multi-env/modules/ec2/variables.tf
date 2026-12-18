variable "ec2_instance_name" {
description = "This variable hold EC2 instance name"
default = "terra-automate-server"
type = string
}

variable "ec2_instance_id" {
description = "This variable hold EC2 instance ami ID"
default = "ami-02254f23edf01d2b6"
type = string
}

variable "ec2_instance_count" {
description = "This variable hold EC2 instance count"
type = number
}

variable "ec2_volume_size" {
description = "This variable hold EC2 instance volume size"
default = 10
type = number
}

variable "ec2_instance_type" {
description = "This variable hold EC2 instance type"
default = "t3.micro"
type = string
}


variable "ec2_instance_state" {
description = "This variable hold EC2 instance state"
default = "running"
type = string
}

variable "env" {
description = "This variable hold the environment name"
type = string
}
