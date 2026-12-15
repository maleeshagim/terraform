
resource "aws_subnet" "pub-sub-01" {
  vpc_id     = aws_vpc.terra-vpc-01.id
  cidr_block = "10.0.0.0/24"

  tags = {
    Name : "pub-sub-01"
    Location : var.region
  }
}