output "public_ip_ec2" {
  value = aws_instance.terrPractice4.public_ip
}

output "id_ec2" {
  value = aws_instance.terrPractice4.id
}

output "id_vpc" {
  value = module.network.vpc_id
}