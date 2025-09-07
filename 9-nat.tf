resource "aws_eip" "nat" {
  domain = "vpc"

  tags = {
    Name = "nat"
  }
}

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.web-app-subnet-public.id
  depends_on    = [aws_internet_gateway.web-app-ig]

  tags = {
    Name = "hydro_nat"
  }
}
