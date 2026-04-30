resource "aws_vpc" "DemoVPC" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  tags = {
    "Name" = var.vpc_name
  }
}

resource "aws_internet_gateway" "DemoIGW" {
  vpc_id = aws_vpc.DemoVPC.id
  tags = {
    "Name" = var.igw_name
  }
}

resource "aws_subnet" "DemoSubnet-1" {
  vpc_id            = aws_vpc.DemoVPC.id
  cidr_block        = var.subnet1_cidr
  availability_zone = var.az1
  tags = {
    "Name" = var.subnet1_name
  }
}

resource "aws_subnet" "DemoSubnet-2" {
  vpc_id            = aws_vpc.DemoVPC.id
  cidr_block        = var.subnet2_cidr
  availability_zone = var.az2
  tags = {
    "Name" = var.subnet2_name
  }
}

resource "aws_subnet" "DemoSubnet-3" {
  vpc_id            = aws_vpc.DemoVPC.id
  cidr_block        = var.subnet3_cidr
  availability_zone = var.az3
  tags = {
    "Name" = var.subnet3_name
  }
}

resource "aws_route_table" "DemoRouteTable" {
  vpc_id = aws_vpc.DemoVPC.id
  tags = {
    "Name" = "OLA-Public-RTB"
  }
  route {
    gateway_id = aws_internet_gateway.DemoIGW.id
    cidr_block = "0.0.0.0/0"
  }
}

resource "aws_route_table_association" "DemoRTBSubnet-1Associate" {
  route_table_id = aws_route_table.DemoRouteTable.id
  subnet_id      = aws_subnet.DemoSubnet-1.id
}

resource "aws_route_table_association" "DemoRTBSubnet-2Associate" {
  route_table_id = aws_route_table.DemoRouteTable.id
  subnet_id      = aws_subnet.DemoSubnet-2.id
}

resource "aws_route_table_association" "DemoRTBSubnet-3Associate" {
  route_table_id = aws_route_table.DemoRouteTable.id
  subnet_id      = aws_subnet.DemoSubnet-3.id
}
