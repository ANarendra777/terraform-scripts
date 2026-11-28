# Creating vpc

resource "aws_vpc" "tf-vpc" {
  cidr_block       = "10.0.0.0/24"
  instance_tenancy = "default"

  tags = {
    Name = "my-tf-vpc"
  }
}


# Creating public subnet

resource "aws_subnet" "pub-sn" {
  vpc_id     = aws_vpc.tf-vpc.id
  cidr_block = "10.0.0.0/25"

  tags = {
    Name = "pub-sn"
  }
}


# Creating private subnet

resource "aws_subnet" "priv-sn" {
  vpc_id     = aws_vpc.tf-vpc.id
  cidr_block = "10.0.0.128/25"

  tags = {
    Name = "priv-sn"
  }
}


# Creating IGW

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.tf-vpc.id

  tags = {
    Name = "tf-igw"
  }
}


# Creating public route table

resource "aws_route_table" "pub-rt" {
  vpc_id = aws_vpc.tf-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "pub-rt"
  }
}


# Creating private route table

resource "aws_route_table" "priv-rt" {
  vpc_id = aws_vpc.tf-vpc.id

  tags = {
    Name = "priv-rt"
  }
}


# Associating pub-sn to pub-rt

resource "aws_route_table_association" "pub-ass" {
  subnet_id      = aws_subnet.pub-sn.id
  route_table_id = aws_route_table.pub-rt.id
}



# Associating priv-sn to priv-rt

resource "aws_route_table_association" "priv-ass" {
  subnet_id      = aws_subnet.priv-sn.id
  route_table_id = aws_route_table.priv-rt.id
}

