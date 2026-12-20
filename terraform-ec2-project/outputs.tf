output "instance_id" {
    description = "ID of the created EC2 instance"
    value       = module.ec2.instance_id
  
}

output "instance_public_ip" {
    description = "Public IP address of the created EC2 instance"
    value       = module.ec2.instance_public_ip
}

output "instance_private_ip" {
    description = "Private IP address of the created EC2 instance"
    value       = module.ec2.instance_private_ip
}

output "instance_private_dns" {
    description = "Private DNS of the created EC2 instance"
    value       = module.ec2.instance_private_dns
}

output "jenkins_worker_instance_id" {
    description = "ID of the Jenkins worker EC2 instance"
    value       = module.jenkins_worker.instance_id
}

output "jenkins_worker_public_ip" {
    description = "Public IP address of the Jenkins worker EC2 instance"
    value       = module.jenkins_worker.instance_public_ip
}

output "jenkins_worker_private_ip" {
    description = "Private IP address of the Jenkins worker EC2 instance"
    value       = module.jenkins_worker.instance_private_ip
}

output "security_group_id" {
    description = "ID of the created Security Group"
    value       = module.security_group.security_group_id
}