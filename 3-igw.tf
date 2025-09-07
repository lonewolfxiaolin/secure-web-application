resource "aws_internet_gateway" "web-app-ig" {
  vpc_id = aws_vpc.web-app-vpc.id

  tags = {
    Name = "igw matrix"
  }
}
