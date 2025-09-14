data "aws_region" "current" {}

locals {
    current_region = data.aws_region.current.region
}

variable "ami_map" {
    type = map(string)
    default = {
        us-east-1 = "ami-0b09ffb6d8b58ca91",
        us-east-2 = "ami-0634f3c109dcdc659",
        us-west-1 = "ami-0d9e15a8edf01ec21",
        us-west-2 = "ami-0a94a1259c5779e00"
    }
}

variable "instance_type_map" {
    type = map(string)
    default = {
        nano = "t2.nano",
        micro = "t2.micro",
        small = "t2.small",
        medium = "t2.medium",
        large = "t2.large"
    }
}

variable "server_list" {
    type = list(string)
    default = ["Ecommerce Server","Food Server"]
}

variable "ingress_rules" {
    type = map(object({
        ports = list(number),
        protocol = string,
        cidr_blocks = list(string),
        description = string
    }))
    default = {
        ssh = {ports = [22,22],
               protocol = "TCP",
               cidr_blocks = ["0.0.0.0/0"],
               description = "SSH Rule"},
        http = {ports = [80,80],
                protocol = "TCP",
                cidr_blocks = ["0.0.0.0/0"],
                description = "HTTP Rule"},
        https = {ports = [443,443],
                 protocol = "TCP",
                 cidr_blocks = ["0.0.0.0/0"],
                 description = "HTTPS Rule"},
    }
}

variable "egress_rules" {
    type = map(object({
        ports = list(number),
        protocol = string,
        cidr_blocks = list(string),
        description = string
    }))
    default = {
        all_ports = {ports = [0,0],
                     protocol = "-1",
                     cidr_blocks = ["0.0.0.0/0"],
                     description = "All Ports Rule"} 
    }
}

variable "vpc_cidr_block" {
    type = string
    default = "10.0.0.0/16"
}

variable "subnet1_cidr_block" {
    type = string
    default = "10.0.1.0/24"
}

variable "subnet2_cidr_block" {
    type = string
    default = "10.0.2.0/24"
}

variable "subnet3_cidr_block" {
    type = string
    default = "10.0.3.0/24"
}