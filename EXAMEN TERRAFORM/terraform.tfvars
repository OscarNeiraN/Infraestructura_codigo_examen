aws_region   = "us-east-1"

project_name = "Examen-Cloud"

enable_network = true
enable_compute = true
create_db      = true

vpc_cidr = "10.0.0.0/16"

subnets_config = {
  "public-a" = { az = "us-east-1a", net_num = 1 } 
  "public-b" = { az = "us-east-1b", net_num = 2 }
}

instances_config = {
  "AppServer1" = { subnet_key = "public-a", type = "t2.micro" }
  "AppServer2" = { subnet_key = "public-b",type = "t2.micro" }
}

db_config = {
  engine         = "mysql"
  engine_version = "5.7"
  instance_class = "db.t3.micro"
  username       = "admin"
  password       = "Admin123456!"
  storage        = 20
}