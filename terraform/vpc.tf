data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_vpc" "air_gapped" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "air-gapped-rag-vpc"
  }
}

# Strictly Private Subnets (No IGW or NAT attached)
resource "aws_subnet" "private_subnets" {
  count             = 2
  vpc_id            = aws_vpc.air_gapped.id
  cidr_block        = cidrsubnet(aws_vpc.air_gapped.cidr_block, 8, count.index)
  availability_zone = data.aws_availability_zones.available.names[count.index]

  tags = {
    Name = "air-gapped-private-subnet-${count.index + 1}"
  }
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.air_gapped.id

  tags = {
    Name = "air-gapped-rt"
  }
}

resource "aws_route_table_association" "private" {
  count          = 2
  subnet_id      = aws_subnet.private_subnets[count.index].id
  route_table_id = aws_route_table.private.id
}