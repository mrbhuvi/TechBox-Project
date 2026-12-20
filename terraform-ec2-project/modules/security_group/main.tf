# Create Security Group

resource "aws_security_group" "this" {

  name        = var.security_group_name
  description = "Security group managed by Terraform"
  vpc_id      = var.vpc_id

  # Dynamic Ingress Rules

  dynamic "ingress" {
    for_each = var.ingress_rules

    content {
      description = ingress.value.description
      from_port   = ingress.value.from_port
      to_port     = ingress.value.to_port
      protocol    = ingress.value.protocol
      cidr_blocks = ingress.value.cidr_blocks
    }
  }

  # Allow Outbound Traffic

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name      = var.security_group_name
    ManagedBy = "Terraform"
  }
}