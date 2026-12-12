variable "ec2_instance_name" {
description = "This variable hold EC2 instance name"
default = "terra-automate-server"
type = string
}


variable "ec2_volume_size" {
description = "This variable hold EC2 instance volume size"
default = 10
type = number
}


variable "ec2_instance_state" {
description = "This variable hold EC2 instance state"
default = "running"
type = string
}
