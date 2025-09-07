resource "aws_subnet" "web-app-subnet-public" {
  vpc_id                  = aws_vpc.web-app-vpc.id
  cidr_block              = "10.50.15.0/24"
  availability_zone       = "us-east-2a"
  map_public_ip_on_launch = true

  tags = {
    Name = "berserk"
  }
}

resource "aws_subnet" "web-app-subnet-public-2" {
  vpc_id                  = aws_vpc.web-app-vpc.id
  cidr_block              = "10.50.16.0/24"
  availability_zone       = "us-east-2b"
  map_public_ip_on_launch = true

  tags = {
    Name = "berserk-2"
  }
}


resource "aws_subnet" "web-app-subnet-private" {
  vpc_id            = aws_vpc.web-app-vpc.id
  cidr_block        = "10.50.25.0/24"
  availability_zone = "us-east-2c"

  tags = {
    Name = "private-subnet"
  }
}
