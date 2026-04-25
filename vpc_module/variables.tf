#### Variables by :
######### Regions   ####
variable "aws_region" {
  description = "AWS region where resources will be deployed"
  type        = string
  default     = "us-east-1"
}

variable "availability_zone" {
  description = "availability_zone A in aws regions"
  type = string 
  default = "us-east-1a"

}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr_block" {
  description= "CIDR block for public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "route_table_CIDR" {
  description = "CIDR block for route table"
  type = string
  default = "0.0.0.0/0"

}

variable "key_pair_name" {
  description = "The name of the AWS key pair to use for SSH access"
  type        = string
}




