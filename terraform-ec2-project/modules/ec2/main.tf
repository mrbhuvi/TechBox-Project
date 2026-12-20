# Get Latest Amazon Linux 2023 AMI

data "aws_ssm_parameter" "ami" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

# Create EC2 Instance

resource "aws_instance" "this" {

  ami           = var.ami_id
  instance_type = var.instance_type

  key_name = var.key_name
  

  subnet_id = var.subnet_id

  vpc_security_group_ids = var.security_group_ids

  user_data = var.user_data

  user_data_replace_on_change = true

  root_block_device {
    volume_size           = 20
    volume_type           = "gp3"
    delete_on_termination = true
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  tags = {
    Name        = var.instance_name
    Environment = "Dev"
    ManagedBy   = "Terraform"
    Project     = "techBox-Project"
  }
}