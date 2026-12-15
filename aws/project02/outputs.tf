output "web_public_ip" {
  value = aws_instance.web-server-01.public_ip
}

