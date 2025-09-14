resource "aws_vpc" "vpc_challenge2" {
    cidr_block = var.vpc_cidr_block
    instance_tenancy = "default"
    tags = {
        Name = "vpc-challenge2"
    }
}