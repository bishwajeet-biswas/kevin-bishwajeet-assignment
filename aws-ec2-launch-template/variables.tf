
variable "trubit_template" {
  description = "Consolidated configuration for Nginx infrastructure"
  type = object({
    ami_id               = string
    instance_type        = string
    key_name             = string
    region               = string
    availability_zone    = string
    vpc_id               = string
    subnets              = list(string)
    security_group_ids   = list(string)
    iam_instance_profile = string
    certificate_arn      = string
    target_instance_id   = string
    asg_min_size         = number
    asg_max_size         = number
    asg_desired_cap      = number
    
    ingress_rules = map(object({
      from_port   = number
      to_port     = number
      ip_protocol = string
      description = string
      cidr_ipv4   = string
    }))

    egress_rules = map(object({
      ip_protocol = string
      cidr_ipv4   = string
    }))
  })
}
