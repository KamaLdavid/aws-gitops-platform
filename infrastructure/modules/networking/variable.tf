variable "project_name" {
  type        = string
  description = "Name of the project"

  validation {
    condition     = length(trimspace(var.project_name)) > 0
    error_message = "Project name should be empty"
  }
}

variable "environment" {
  type = string
  validation {
    condition     = contains(["dev", "prod", "staging"], var.environment)
    error_message = "environment should be dev,prod,staging"
  }

}

variable "vpc_cidr" {
  type = string
  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "Provide a valid cidr"
  }
}

variable "availability_zones" {
  type = list(string)
  validation {
    condition     = length(var.availability_zones) >= 2
    error_message = "At least two Availability Zones are required"
  }
}

variable "public_subnet_cidrs" {
  type = list(string)
  validation {
    condition = (
      length(var.private_subnet_cidrs) == length(var.availability_zones) &&
      alltrue([for cidr in var.public_subnet_cidrs : can(cidrnetmask(cidr))])
    )
    error_message = "Public subnet CIDRs must be valid and match the number of Availability Zones"
  }
}

variable "private_subnet_cidrs" {
  type = list(string)
  validation {
    condition = (
      length(var.private_subnet_cidrs) == length(var.availability_zones) &&
      alltrue([for cidr in var.private_subnet_cidrs : can(cidrnetmask(cidr))]
    ))
    error_message = "Private subnet CIDRs must be valid and match the number of Availability Zones"
  }
}