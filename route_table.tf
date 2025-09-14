resource "aws_route_table" "route_table_challenge2" {
    vpc_id = aws_vpc.vpc_challenge2.id
    route {
        cidr_block =  "0.0.0.0/0"
        gateway_id = aws_internet_gateway.gateway_challenge2.id
    }
    tags = {
        Name = "Route to internet"
    }
}

resource "aws_route_table_association" "rt_association1_chalenge2" {
    subnet_id = aws_subnet.subnet1_challenge2.id
    route_table_id = aws_route_table.route_table_challenge2.id
}

resource "aws_route_table_association" "rt_association2_chalenge2" {
    subnet_id = aws_subnet.subnet2_challenge2.id
    route_table_id = aws_route_table.route_table_challenge2.id   
}