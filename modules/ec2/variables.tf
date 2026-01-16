variable "project" {}
variable "vpc_id" {}
variable "vpc_cider" {}
variable "public_subnet_id" {}
variable "public_ec2_sg_id" {}
variable "instance_type" { default = "t3.micro" }
variable "ami_id" {}
variable "key_name" {}