output "instance_public_ips" {
  value = aws_instance.web-server-instance.public_ip
}
output "instance_public_dns" {
  value = aws_instance.web-server-instance.public_dns
}

output "load_balancer_dns" {
  value = "http://${aws_lb.web_lb.dns_name}"
}
