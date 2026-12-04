#region name
variable "cloud_region" {
    description = "name of aws region where the resource is going to be deployed"
    default = "us-east-2" #default value
    type = string #optional
  
}

variable "os_image" {}

variable "vm_size" {}

variable "vm_name" {}

variable "vm_key_name" {}

variable "vpc_info" {}

variable "vpc_subnet_range" {}
variable "vpc_subnet_name" {}
variable "vpc_public_ip" {}

variable "aws_key_name" {}