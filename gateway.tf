resource "aws_internet_gateway" "gateway_challenge2" {
    vpc_id = aws_vpc.vpc_challenge2.id
}