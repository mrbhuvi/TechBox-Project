data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

#Security Group Module

module "security_group" {
  source = "./modules/security_group"

  vpc_id        = data.aws_vpc.default.id
  ingress_rules = var.ingress_rules

  security_group_name = "${var.instance_name}-sg"
}


#EC2 Module

module "ec2" {
    source = "./modules/ec2"

    instance_type = var.instance_type
    instance_name = var.instance_name
    key_name      = var.key_name
    ami_id        = var.ami_id

    subnet_id      = data.aws_subnets.default.ids[0]

    security_group_ids = [module.security_group.security_group_id]

    user_data = file("${path.module}/userdata/install.sh")

    depends_on = [module.security_group]


}

module "jenkins_worker" {
  source = "./modules/ec2"

  instance_type = var.instance_type
  instance_name = "jenkins-worker"
  key_name      = var.key_name
  ami_id        = var.ami_id

  subnet_id          = data.aws_subnets.default.ids[0]
  security_group_ids = [module.security_group.security_group_id]
  user_data          = file("${path.module}/userdata/install.sh")

  depends_on = [module.security_group]
}
module "sonarqube" {
  source = "./modules/ec2"

  instance_type = "c7i-flex.large"
  instance_name = "Sonar-Qube"
  key_name      = var.key_name
  ami_id        = var.ami_id

  subnet_id          = data.aws_subnets.default.ids[0]
  security_group_ids = [module.security_group.security_group_id]
  user_data          = file("${path.module}/userdata/install.sh")

  depends_on = [module.security_group]
}