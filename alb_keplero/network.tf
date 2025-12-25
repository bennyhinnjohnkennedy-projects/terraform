data "aws_subnet" "private_subnet_AZ1" {
  vpc_id = var.dmf_vpc_id
  tags = {
    Name = var.dmf_private_subnet_name_AZ1
  }
}

data "aws_subnet" "private_subnet_AZ2" {
  vpc_id = var.dmf_vpc_id
  tags = {
    Name = var.dmf_private_subnet_name_AZ2
  }
}
