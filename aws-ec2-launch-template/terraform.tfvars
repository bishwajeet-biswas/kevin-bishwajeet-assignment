trubit_template = {
  ami_id               = "ami-06f1fc9ae5ae7f31e"
  instance_type        = "t3.micro"
  key_name             = "poc"
  region               = "us-east-2"
  availability_zone    = "us-east-2b"
  vpc_id               = "vpc-0dda7550e28dc0969"
  subnets              = ["subnet-04175fb4cd8e1f611", "subnet-06401570b81d4340f"]
  security_group_ids   = ["sg-0c3c953fe8f468a49"]         
  iam_instance_profile = "poc-instance-profile"           
  certificate_arn      = "arn:aws:acm:us-east-2:123456789012:certificate/your-cert-id"
  target_instance_id   = "i-0f6d38a07d50d080f"
    asg_min_size      = 1
  asg_max_size      = 3
  asg_desired_cap   = 1
  ingress_rules = {
    all_http = {
      from_port   = 80
      to_port     = 80
      ip_protocol = "tcp"
      description = "HTTP web traffic"
      cidr_ipv4   = "192.168.90.0/32"
    }
    all_https = {
      from_port   = 443
      to_port     = 443
      ip_protocol = "tcp"
      description = "HTTPS web traffic"
      cidr_ipv4   = "192.168.30.0/32"
    }
  }

  egress_rules = {
    all = {
      ip_protocol = "-1"
      cidr_ipv4   = "0.0.0.0/0"
    }
  }
}
