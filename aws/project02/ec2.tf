resource "aws_instance" "web-server-01" {
  ami                         = "ami-0bea84de378110048"
  instance_type               = "t2.micro"
  subnet_id                   = aws_subnet.pub-sub-01.id
  vpc_security_group_ids      = [aws_security_group.web-sg.id]
  associate_public_ip_address = true

  user_data = file("${path.module}/scripts/install_apache.sh")

  instance_market_options {
    market_type = "spot"

    spot_options {
      spot_instance_type             = "persistent"
      instance_interruption_behavior = "stop"
    }
  }

  root_block_device {
    volume_size           = 8
    delete_on_termination = true
  }

  tags = {
    Name : "web-server-01"
    Location : var.region
  }
}



