
output "vpc_id" {
  value = module.networking.vpc_id
}

output "public_subnet_ids" {
  value = module.networking.pub_subnet_ids
}

output "private_subnet_ids" {
  value = module.networking.priva_sub_ids
}

output "alb_security_group_id" {
  value = module.networking.alb_security_group_id

}

output "application_security_group_id" {
  value = module.networking.application_security_group_id

}

output "alb_dns_name" {
  value = module.load_balance.alb_dns_name

}

output "alb_arn" {
  value = module.load_balance.alb_arn

}

output "target_group_arn" {
  value = module.load_balance.target_group_arn

}

output "ecr_repository_name" {
  value = module.ecr.repository_name

}

output "ecr_repository_url" {
  value = module.ecr.repository_url

}

output "repository_arn" {
  value = module.ecr.repository_arn

}