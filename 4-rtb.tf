# Public Route Table
resource "aws_route_table" "web-app-public-rt" {
  vpc_id = aws_vpc.web-app-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.web-app-ig.id
  }
  tags = {
    Name = "app-rt"
  }
}

resource "aws_route_table_association" "web_rta_public" {
  subnet_id      = aws_subnet.web-app-subnet-public.id
  route_table_id = aws_route_table.web-app-public-rt.id
}

# Private Route Table
resource "aws_route_table" "web-app-private-rt" {
  vpc_id = aws_vpc.web-app-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.web-app-ig.id
  }
  tags = {
    Name = "app-rt-private"
  }
}

resource "aws_route_table_association" "web_rta_private" {
  subnet_id      = aws_subnet.web-app-subnet-private.id
  route_table_id = aws_route_table.web-app-private-rt.id
}
