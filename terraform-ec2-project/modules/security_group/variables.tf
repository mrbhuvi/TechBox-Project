variable "vpc_id" {
    description = "VPC ID"
    type        = string
  
}

variable "security_group_name" {
    description = "Security group name"
    type        = string
}

variable "ingress_rules" {
    description = "Ingress rules for the security group"
    type = list(object({
        description = string
        from_port   = number
        to_port     = number
        protocol    = string
        cidr_blocks = list(string)
    }))
}
