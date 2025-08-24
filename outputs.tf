output "public_ip_addresses" {
  value = [
    for k, v in aws_instance.ec2 : v.public_ip
  ]
}

output "user_data" {
  value = local.user_data
}