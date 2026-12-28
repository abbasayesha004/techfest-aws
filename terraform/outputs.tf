output "web_public_ips" {
  value = aws_instance.web[*].public_ip
}
output "web_private_ips" {
  value = aws_instance.web[*].private_ip
}
output "lb_public_ip" {
  value = aws_instance.lb.public_ip
}
output "website_url" {
  value = "http://${aws_instance.lb.public_ip}"
}
