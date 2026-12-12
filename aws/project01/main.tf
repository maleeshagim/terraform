# vpc 1 
resource "aws_vpc" "terra-vpc-01" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name : "terra-vpc-01"
    Location : var.region
    Env : var.env
  }
}

# private subnet 1 
resource "aws_subnet" "pri-sub-1" {
  vpc_id     = aws_vpc.terra-vpc-01.id
  cidr_block = "10.0.0.0/24"

  tags = {
    Name : "pri-sub-1"
    Location : var.region
    Env : var.env
  }
}

# private route table
resource "aws_route_table" "private-route-table" {
  vpc_id = aws_vpc.terra-vpc-01.id

  tags = {
    Name : "private-route-table"
    Location : var.region
    Env : var.env
  }
}

# private route
resource "aws_route_table_association" "private-routes" {
  subnet_id      = aws_subnet.pri-sub-1.id
  route_table_id = aws_route_table.private-route-table.id
}







