rds_extra_security_rules = {
  application_subnet = {
    cidr_blocks = ["192.168.30.0/24", "192.168.50.0/24", "192.168.90.0/24", "192.168.0.0/24"]
  }
  eks_cluster_old = {
    source_security_group_id = "sg-0c3c953fe8f468a49"
  }
  trubit_vpn = {
    cidr_blocks = ["103.211.15.105/32"]
  }
}
