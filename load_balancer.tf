resource "aws_lb" "lb_challenge2" {
    name = "External-ELB"
    internal = "false"
    load_balancer_type = "application"
    security_groups = [aws_security_group.web_traffic.id]
    subnets = [aws_subnet.subnet1_challenge2.id, aws_subnet.subnet2_challenge2.id]    
}

resource "aws_lb_target_group" "lb_target_challenge2" {
    name = "ELBTargetGroup"
    port = 80
    protocol = "HTTP"
    vpc_id = aws_vpc.vpc_challenge2.id
    health_check {
        path = "/health"
        port = 80
        protocol = "HTTP"
    }
}

resource "aws_lb_target_group_attachment" "ecommerce" {
    target_group_arn = aws_lb_target_group.lb_target_challenge2.arn
    target_id = aws_instance.ecommerce.id
    port = 80
    depends_on = [aws_lb_target_group.lb_target_challenge2,
                  aws_instance.ecommerce]          
}

resource "aws_lb_target_group_attachment" "food" {
    target_group_arn = aws_lb_target_group.lb_target_challenge2.arn
    target_id = aws_instance.food.id
    port = 80
    depends_on = [aws_lb_target_group.lb_target_challenge2,
                  aws_instance.food]    
}

resource "aws_lb_listener" "lb_listener_challenge2" {
    load_balancer_arn = aws_lb.lb_challenge2.arn
    port = 80
    protocol = "HTTP"
    default_action {
        type = "forward"
        target_group_arn = aws_lb_target_group.lb_target_challenge2.arn
    }
}