resource "aws_security_group" "web-sg" {
  vpc_id      = aws_vpc.terra-vpc-01.id
  name        = "http"
  description = "allow http port 80 web traffic"

  tags = {
    Name : "web-sg"
    Location : var.region
  }
}

# rule for http (port 80) incomming web traffic 
resource "aws_vpc_security_group_ingress_rule" "allow_http_ipv4" {
  security_group_id = aws_security_group.web-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

/*
# rule for ssh (port 22) incomming ssh traffic 
resource "aws_vpc_security_group_ingress_rule" "allow_ssh_ipv4" {
  security_group_id = aws_security_group.web-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}
*/

# all outbound traffic allow 
resource "aws_vpc_security_group_egress_rule" "allow_all_out" {
  security_group_id = aws_security_group.web-sg.id
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
}