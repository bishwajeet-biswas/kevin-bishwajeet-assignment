variable "rds_cluster" {
  type = object({
    name                                = string
    engine                              = string #Defaults to `aurora`. Valid Values: `aurora`, `aurora-mysql`, `aurora-postgresql`"
    port                                = string
    engine_mode                         = optional(string) # `global`, `multimaster`, `parallelquery`, `provisioned`, `serverless`. Defaults to: `provisioned`"
    engine_version                      = string
    db_family                           = string
    instance_class                      = string
    instances                           = any
    vpc_id                              = string # "vpc-09a664c8f0a4ddb7d"
    subnets                             = list(string)
    create_db_subnet_group              = optional(bool)
    db_subnet_group_name                = optional(string)
    storage_encrypted                   = optional(bool)
    apply_immediately                   = optional(bool)
    monitoring_interval                 = optional(number)
    enabled_cloudwatch_logs_exports     = optional(list(string)) #  `audit`, `error`, `general`, `slowquery`, `postgresql`"
    tags                                = optional(any)
    db_parameter_group_name             = optional(string) # null
    db_cluster_parameter_group_name     = optional(string)
    copy_tags_to_snapshot               = optional(bool)
    deletion_protection                 = optional(bool)
    final_snapshot_identifier           = optional(string)
    skip_final_snapshot                 = optional(bool)
    iops                                = optional(string) # null
    alias                               = optional(string)
    iam_database_authentication_enabled = optional(bool)
    kms_key_id                          = optional(string)
    db_username                         = string
    # db_password                           = string
    manage_master_user_password           = optional(bool)
    manage_master_user_password_rotation  = optional(bool)
    backup_retention_period               = string
    preferred_backup_window               = string
    cluster_tags                          = map(string)
    performance_insights_enabled          = optional(bool)
    performance_insights_retention_period = optional(number)
    # autoscaling
    autoscaling_enabled            = optional(bool)
    autoscaling_max_capacity       = optional(number)
    autoscaling_min_capacity       = optional(number)
    autoscaling_policy_name        = optional(string)
    predefined_metric_type         = optional(string) # `RDSReaderAverageCPUUtilization` and `RDSReaderAverageDatabaseConnections`"
    autoscaling_scale_in_cooldown  = optional(number) # 300
    autoscaling_scale_out_cooldown = optional(number) # 300
    autoscaling_target_cpu         = optional(number) # 70
    autoscaling_target_connections = optional(number) # 700

    # security group
    additional_security_group_ids  = optional(list(string))
    create_security_group          = optional(bool)
    security_group_name            = optional(string)
    security_group_use_name_prefix = optional(string)
    security_group_description     = optional(string)
    security_group_rules           = optional(any)
    security_group_tags            = optional(map(string))

  })
  description = "RDS Cluster Definition"

}

variable "region" {
  type = string
}

variable "rds_extra_security_rules" {
  type        = any
  description = "map of VPC security rules to associate to the cluster in addition to the security group created"
  default     = {}
}