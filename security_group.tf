resource "aws_security_group" "web_traffic" {
    name = "Web Traffic Rules"
    vpc_id = aws_vpc.vpc_challenge2.id
    dynamic "ingress" {
        iterator = rule
        for_each = var.ingress_rules
        content {
            from_port = lookup(rule.value,"ports")[0]
            to_port = lookup(rule.value,"ports")[1]
            protocol = lookup(rule.value,"protocol")
            cidr_blocks = lookup(rule.value,"cidr_blocks")
            description = lookup(rule.value,"description")
        }
    }
        dynamic "egress" {
        iterator = rule
        for_each = var.egress_rules
        content {
            from_port = lookup(rule.value,"ports")[0]
            to_port = lookup(rule.value,"ports")[1]
            protocol = lookup(rule.value,"protocol")
            cidr_blocks = lookup(rule.value,"cidr_blocks")
            description = lookup(rule.value,"description")
        }
    }
}