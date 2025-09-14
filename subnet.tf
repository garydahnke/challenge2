resource "aws_subnet" "subnet1_challenge2" {
    vpc_id = aws_vpc.vpc_challenge2.id
    cidr_block = var.subnet1_cidr_block
    map_public_ip_on_launch = "false"
    availability_zone = "${local.current_region}a"
    tags = {
        Name = "public-subnet1-challenge2"
    }
}

resource "aws_subnet" "subnet2_challenge2" {
    vpc_id = aws_vpc.vpc_challenge2.id
    cidr_block = var.subnet2_cidr_block
    map_public_ip_on_launch = "false"
    availability_zone = "${local.current_region}b"
    tags = {
        Name = "public-subnet2-challenge2"
    }
}

resource "aws_subnet" "subnet3_challenge2" {
    vpc_id = aws_vpc.vpc_challenge2.id
    cidr_block = var.subnet3_cidr_block
    map_public_ip_on_launch = "false"
    availability_zone = "${local.current_region}c"
    tags = {
        Name = "private-subnet3-challenge2"
    }
}