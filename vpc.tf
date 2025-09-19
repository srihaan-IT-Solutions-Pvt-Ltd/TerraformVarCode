resource "aws_vpc" "main" {
  cidr_block       = "${var.vpc_cidr_block}"
  instance_tenancy = "default"

  tags = {
    Name = "${var.Nametag}-vpc"
  }
}

resource "aws_subnet" "pub_subnet" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "${var.subnet1_cidr_block}"

  tags = {
    Name = "${var.Nametag}-pubsubnet"
  }
}

resource "aws_subnet" "prv_subnet" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "${var.subnet2_cidr_block}"

  tags = {
    Name = "${var.Nametag}-prvsubnet"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.Nametag}-IGW"
  }
}

resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "${var.pubrt_cidr_block}"
    gateway_id = aws_internet_gateway.igw.id
  }
  tags = {
    Name = "${var.Nametag}-public_route_table"
  }
}
