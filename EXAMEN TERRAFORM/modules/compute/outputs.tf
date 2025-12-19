output "security_group_id" { value = aws_security_group.allow_http_ssh.id }
output "instance_ips"      { value = { for k, v in aws_instance.apps : k => v.public_ip } }