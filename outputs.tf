output "region1_public_ip" {
  value = aws_instance.nginx_region1.public_ip
}

output "region2_public_ip" {
  value = aws_instance.nginx_region2.public_ip
}
