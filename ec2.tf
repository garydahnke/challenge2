resource "aws_instance" "ecommerce" {
    ami = lookup(var.ami_map,local.current_region)
    instance_type = lookup(var.instance_type_map, "micro")
    vpc_security_group_ids = [aws_security_group.web_traffic.id]
    subnet_id = aws_subnet.subnet1_challenge2.id
    associate_public_ip_address = true
    user_data = file("install.sh")
    tags = {
        Name = var.server_list[0]
    }
} 

resource "aws_instance" "food" {
    ami = lookup(var.ami_map,local.current_region)
    instance_type = lookup(var.instance_type_map, "micro")   
    vpc_security_group_ids = [aws_security_group.web_traffic.id] 
    subnet_id = aws_subnet.subnet1_challenge2.id
    associate_public_ip_address = true
    user_data = file("install.sh")
    tags = {
        Name = var.server_list[1]
    }
}