module "rds_cluster" {
  source                          = "terraform-aws-modules/rds-aurora/aws"
  version                         = "~> 9.13.0"
  name                            = var.rds_cluster.name   # "test-aurora-db-postgres96"
  engine                          = var.rds_cluster.engine #"aurora-postgresql"
  engine_mode                     = var.rds_cluster.engine_mode
  engine_version                  = var.rds_cluster.engine_version
  instance_class                  = var.rds_cluster.instance_class
  port                            = var.rds_cluster.port
  db_parameter_group_name         = coalesce(aws_db_parameter_group.aurora_rds.id, var.rds_cluster.db_parameter_group_name)
  db_cluster_parameter_group_name = coalesce(aws_rds_cluster_parameter_group.aurora_cluster_rds.id, var.rds_cluster.db_cluster_parameter_group_name)
  instances                       = coalesce(var.rds_cluster.instances, { one = {} })

  manage_master_user_password          = var.rds_cluster.manage_master_user_password
  manage_master_user_password_rotation = var.rds_cluster.manage_master_user_password_rotation
  # master_user_password_rotation_schedule_expression = "cron(0 0 * * 0)"
  vpc_id                     = var.rds_cluster.vpc_id
  subnets                    = var.rds_cluster.subnets 
  create_db_subnet_group     = coalesce(var.rds_cluster.create_db_subnet_group, true)
  create_security_group      = coalesce(var.rds_cluster.create_security_group, true)
  security_group_tags        = coalesce(var.rds_cluster.security_group_tags, var.rds_cluster.tags)
  security_group_description = coalesce(var.rds_cluster.security_group_description, "Managed and created by terraform")
  security_group_name        = coalesce(var.rds_cluster.security_group_name, var.rds_cluster.name)
  db_subnet_group_name       = coalesce(var.rds_cluster.db_subnet_group_name, "${var.rds_cluster.name}-db-sub-grp")
  copy_tags_to_snapshot      = coalesce(var.rds_cluster.copy_tags_to_snapshot, true)
  deletion_protection        = coalesce(var.rds_cluster.deletion_protection, false)
  security_group_rules       = merge(var.rds_cluster.security_group_rules, var.rds_extra_security_rules)

  performance_insights_enabled = coalesce(var.rds_cluster.performance_insights_enabled, false)
  #   performance_insights_retention_period = coalesce(var.rds_cluster.performance_insights_retention_period, 7)
  storage_encrypted = coalesce(var.rds_cluster.storage_encrypted, true)
  master_username   = var.rds_cluster.db_username
  # master_password                     = data.aws_ssm_parameter.db_password.value
  apply_immediately                   = coalesce(var.rds_cluster.apply_immediately, true)
  monitoring_interval                 = coalesce(var.rds_cluster.monitoring_interval, 10)
  iam_database_authentication_enabled = coalesce(var.rds_cluster.iam_database_authentication_enabled, false)
  enabled_cloudwatch_logs_exports     = coalesce(var.rds_cluster.enabled_cloudwatch_logs_exports, ["postgresql"])
  tags = merge(var.rds_cluster.tags, {
    Terraform = "true"
  })
  final_snapshot_identifier = coalesce(var.rds_cluster.final_snapshot_identifier, false)
  skip_final_snapshot       = coalesce(var.rds_cluster.skip_final_snapshot, true)
  preferred_backup_window   = coalesce(var.rds_cluster.preferred_backup_window, "07:00-09:00")
  backup_retention_period   = coalesce(var.rds_cluster.backup_retention_period, "7")
  ## Autoscaling
  vpc_security_group_ids   = coalesce(var.rds_cluster.additional_security_group_ids, []) // could be used by another vairable 
  autoscaling_enabled      = coalesce(var.rds_cluster.autoscaling_enabled, false)
  autoscaling_max_capacity = coalesce(var.rds_cluster.autoscaling_max_capacity, 2)
  autoscaling_min_capacity = coalesce(var.rds_cluster.autoscaling_min_capacity, 0)
  autoscaling_policy_name  = coalesce(var.rds_cluster.autoscaling_policy_name, "${var.rds_cluster.name}-metric")
  predefined_metric_type   = coalesce(var.rds_cluster.predefined_metric_type, "RDSReaderAverageCPUUtilization")
  #   autoscaling_policy_name        = var.rds_cluster.autoscaling_policy_name != null ? var.rds_cluster.autoscaling_policy_name : "${var.rds_cluster.name}-metric"
  #   predefined_metric_type         = var.rds_cluster.predefined_metric_type != null ? var.rds_cluster.predefined_metric_type : "RDSReaderAverageCPUUtilization"
  autoscaling_scale_in_cooldown  = coalesce(var.rds_cluster.autoscaling_scale_in_cooldown, 300)
  autoscaling_scale_out_cooldown = coalesce(var.rds_cluster.autoscaling_scale_out_cooldown, 300)
  autoscaling_target_cpu         = coalesce(var.rds_cluster.autoscaling_target_cpu, 70)
  autoscaling_target_connections = coalesce(var.rds_cluster.autoscaling_target_connections, 700)
}


resource "aws_db_parameter_group" "aurora_rds" {
  name        = "${var.rds_cluster.name}-aurora-pg"
  family      = var.rds_cluster.db_family
  description = "${var.rds_cluster.name}-aurora-pg"
  tags = merge(var.rds_cluster.tags, {
    Terraform = "true"
  })
}

resource "aws_rds_cluster_parameter_group" "aurora_cluster_rds" {
  name        = "${var.rds_cluster.name}-aurora-cluster-pg"
  family      = var.rds_cluster.db_family
  description = "${var.rds_cluster.name}-aurora-cluster-pg"
  tags = merge(var.rds_cluster.tags, {
    Terraform = "true"
  })
}