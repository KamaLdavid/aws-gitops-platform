variable "project_name" {
  type = string
  validation {
    condition     = length(var.project_name) > 0
    error_message = "project same should be empty"
  }
}

variable "environment" {
  type = string
  validation {
    condition     = contains(["dev", "prod", "staging"], var.environment)
    error_message = "environment should be dev ,prod or staging"
  }
}

variable "vpc_id" {
  type = string
}

variable "public_subnet_ids" {
  type = list(string)
  validation {
    condition     = length(var.public_subnet_ids) >= 2
    error_message = "should have 2 subnet values"
  }

}

variable "alb_security_group_id" {
  type = string

}

variable "health_check_path" {
  type    = string
  default = "/health"

}