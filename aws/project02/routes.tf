resource "aws_route_table" "pub-route" {
  vpc_id = aws_vpc.terra-vpc-01.id

  tags = {
    Name : "pub-route"
    Location : var.region
  }
}

resource "aws_route_table_association" "pub-route-assoc" {
  subnet_id      = aws_subnet.pub-sub-01.id
  route_table_id = aws_route_table.pub-route.id
}

# associate the internet gateway with the public route table 
resource "aws_route" "internet-route" {
  route_table_id         = aws_route_table.pub-route.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.main-IGW.id
}