region = "us-east-2"

rds_cluster = {
  name           = "poc-pg"
  engine         = "aurora-postgresql" 
  port           = "5432"
  engine_mode    = "provisioned" 
  engine_version = "16.4"
  db_family      = "aurora-postgresql16"
  instance_class = "db.t3.micro"
  instances = {
    one = {}
  }
  vpc_id                          = "vpc-0dda7550e28dc0969"
  subnets                         = ["subnet-04175fb4cd8e1f611", "subnet-06401570b81d4340f"]
  create_db_subnet_group          = true
  tags                            = { Environment = "poc", Name = "poc-pg", Creator = "bishwajeet", Owner = "trubit", Project = "trubit" }
  alias                           = "alias/"
  manage_master_user_password     = false
  manage_master_user_password_rotation = false
  db_username                     = "trubitisawesome" #"/trubit/poc/_DATABASE_USER"
  db_password                     = "trubit_password_cannot_be@craked" #"/trubit/poc/DATABASE_PASSWORD"
  backup_retention_period         = "7"
  preferred_backup_window         = "10:00-11:30"
  cluster_tags                    = { Cluster = "poc", Postgresversion = "16.4" }
  performance_insights_enabled    = false
  monitoring_interval             = 10
  enabled_cloudwatch_logs_exports = ["postgresql"]
  # autoscaling
  autoscaling_enabled = true
  # autoscaling_policy_name        =
  autoscaling_max_capacity = 2
  autoscaling_min_capacity = 0
  # security group
  additional_security_group_ids = []
  create_security_group         = true
  security_group_rules          = {}
}

