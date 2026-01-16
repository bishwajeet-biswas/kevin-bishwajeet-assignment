resource "aws_launch_template" "nginx_al2023" {
  name_prefix   = "nginx-al2023-"
  image_id      = var.trubit_template.ami_id
  instance_type = var.trubit_template.instance_type
  key_name      = var.trubit_template.key_name

  vpc_security_group_ids = var.trubit_template.security_group_ids
  user_data              = base64encode(local.nginx_user_data)

  iam_instance_profile {
    name = var.trubit_template.iam_instance_profile
  }

  monitoring {
    enabled = true
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
  }


  block_device_mappings {
    device_name = "/dev/xvda"
    ebs {
      volume_size = 20
      volume_type = "gp3"
    }
  }
}



module "alb" {
  source  = "terraform-aws-modules/alb/aws"
  version = "~> 9.0"

  name    = "trubit-alb"
  vpc_id  = var.trubit_template.vpc_id
  subnets = ["subnet-0ec6e2db9d5a0f4bb", "subnet-00556863b2af71c52"] #var.trubit_template.subnets

  security_group_ingress_rules = var.trubit_template.ingress_rules
  security_group_egress_rules = var.trubit_template.egress_rules

  listeners = {
    http-redirect = {
      port     = 80
      protocol = "HTTP"
      redirect = { port = "443", protocol = "HTTPS", status_code = "HTTP_301" }
    }
    https = {
      port            = 443
      protocol        = "HTTPS"
      certificate_arn = var.trubit_template.certificate_arn
      forward         = { target_group_key = "nginx-tg" }
    }
  }

  target_groups = {
    nginx-tg = {
      backend_protocol = "HTTP"
      backend_port     = 80
      target_type      = "instance"
      create_attachment = false
    }
  }

  tags = {
    Name = "trubit-alb"
  }
}


resource "aws_autoscaling_group" "nginx_asg" {
    depends_on = [module.alb]
  name                = "nginx-asg"
  vpc_zone_identifier = var.trubit_template.subnets
  min_size            = var.trubit_template.asg_min_size
  max_size            = var.trubit_template.asg_max_size
  desired_capacity    = var.trubit_template.asg_desired_cap

  launch_template {
    id      = aws_launch_template.nginx_al2023.id
    version = "$Latest"
  }

  target_group_arns = [module.alb.target_groups["nginx-tg"].arn]

  health_check_type         = "ELB"
  health_check_grace_period = 300

  tag {
    key                 = "Name"
    value               = "nginx-asg-instance"
    propagate_at_launch = true
  }
}
