terraform {
  required_version = ">= 1.8.0"
}

provider "aws" {
  region = "us-east-1" # or whatever region you used earlier
}

module "vpc" {
  source = "../vpc_module"

  # Pass in exactly the variables your module expects
  vpc_cidr_block    = "10.0.0.0/16"
  key_pair_name = var.key_pair_name
  # instance_type = "t3.micro"  # example override for a defaulted var
}

# Re-expose useful outputs, if desired
output "instance_public_ip" {
  value       = module.vpc.instance_public_ip
  description = "Public IP of the EC2 instance launched in the VPC"
}
