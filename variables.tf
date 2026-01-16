variable "aws_region" {
  description = "The AWS region where resources will be managed"
  type        = string
  default     = "us-east-2"
}

variable "project_name" {
  description = "The name of your startup"
  type        = string
  default = "trubit_interview_with_bishwajeet"
}

variable "environment" {
  description = "Deployment environment (e.g., dev, prod)"
  type        = string
  default = "bishwajeet"
}

variable "vpc_config" {
    type = map(object({
        cidr_block = string,
        instance_tenancy = optional(string),
        tags = object({
            Name = string,
            environment = string
        })
    }))
    default = {}
}

variable "my_vpc_subnets" {
    type = map(object({
        vpc_id = string,
        cidr_block = string,
        region = string,
        availability_zone = string
    }))
    default = {}
}

variable "inbound_ports" {
    type = list(number)
    default = [80, 443, 5432]
}

variable "outbound_ports" {
    type = list(number)
    default = [80, 443, 5432]
}

