# vpc 1 
resource "aws_vpc" "terra-vpc-01" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name : "terra-vpc-01"
    Location : var.region
  }
}










