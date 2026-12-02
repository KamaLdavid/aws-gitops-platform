
output "vpc_id" {
  value = aws_vpc.my_vpc.id

}

output "vpc_cidr" {
  value = aws_vpc.my_vpc.cidr_block

}

output "igw_id" {
  value = aws_internet_gateway.terr_igw.id

}

output "pub_subnet_ids" {
  value = aws_subnet.public_sub[*].id
}

output "priva_sub_ids" {
  value = aws_subnet.private_sub[*].id
}

output "public_route_id" {
  value = aws_route_table.public_rt.id
}

output "private_route_id" {
  value = aws_route_table.private_rt.id
}

output "alb_security_group_id" {
  value = aws_security_group.alb_sg.id
}

output "application_security_group_id" {
  value = aws_security_group.application_sg.id
}