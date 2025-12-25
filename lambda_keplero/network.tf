data "aws_subnet" "dmf_non_routable_private_subnet_AZ1" {
  vpc_id = var.dmf_vpc_id
  tags = {
    Name = var.dmf_non_routable_private_subnet_name_AZ1
  }
}

data "aws_subnet" "dmf_non_routable_private_subnet_AZ2" {
  vpc_id = var.dmf_vpc_id
  tags = {
    Name = var.dmf_non_routable_private_subnet_name_AZ2
  }
}

data "aws_subnet" "dmf_routable_private_subnet_AZ1" {
  vpc_id = var.dmf_vpc_id
  tags = {
    Name = var.dmf_routable_private_subnet_name_AZ1
  }
}

data "aws_subnet" "dmf_routable_private_subnet_AZ2" {
  vpc_id = var.dmf_vpc_id
  tags = {
    Name = var.dmf_routable_private_subnet_name_AZ2
  }
}
