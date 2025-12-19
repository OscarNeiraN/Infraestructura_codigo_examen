output "vpc_id" { value = module.network.vpc_id }
output "ec2_public_ips" { value = module.compute.instance_ips }
output "rds_endpoint" { value = module.database.db_endpoint }