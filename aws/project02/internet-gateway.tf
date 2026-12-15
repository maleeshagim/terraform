resource "aws_internet_gateway" "main-IGW" {
  vpc_id = aws_vpc.terra-vpc-01.id

  tags = {
    Name : "main-IGW"
    Location : var.region
  }
}