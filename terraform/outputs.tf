# ------------------------------------------------------------------------------
# Terraform Outputs for Checkmk EC2 Provisioning
# These values are useful for Ansible, audit, debugging, and further automation.
# ------------------------------------------------------------------------------

# ---------------------------
# Checkmk Server EC2 Outputs
# ---------------------------
output "checkmk_instance_name" {
  description = "Name of the Checkmk EC2 instance"
  value       = var.checkmk_instance_name
}

output "checkmk_instance_private_ip" {
  description = "Private IP of the Checkmk EC2 instance"
  value       = aws_instance.checkmk_ec2_instance.private_ip
}

output "checkmk_instance_id" {
  description = "Instance ID of the Checkmk EC2 instance"
  value       = aws_instance.checkmk_ec2_instance.id
}

output "checkmk_availability_zone" {
  description = "Availability zone of the Checkmk EC2 instance"
  value       = aws_instance.checkmk_ec2_instance.availability_zone
}

output "checkmk_instance_role" {
  description = "Role tag of the Checkmk EC2 instance"
  value       = var.checkmk_role_tag
}

# ---------------------------
# Linux Server EC2 Outputs
# ---------------------------
output "linux_instance_name" {
  description = "Name of the Linux EC2 instance"
  value       = var.linux_instance_name
}

output "linux_instance_private_ip" {
  description = "Private IP of the Linux EC2 instance"
  value       = aws_instance.linux_ec2_instance.private_ip
}

output "linux_instance_id" {
  description = "Instance ID of the Linux EC2 instance"
  value       = aws_instance.linux_ec2_instance.id
}

output "linux_availability_zone" {
  description = "Availability zone of the Linux EC2 instance"
  value       = aws_instance.linux_ec2_instance.availability_zone
}

output "linux_instance_role" {
  description = "Role tag of the Linux EC2 instance"
  value       = var.linux_role_tag
}

# ---------------------------
# Windows Server EC2 Outputs
# ---------------------------
output "windows_instance_name" {
  description = "Name of the Windows EC2 instance"
  value       = var.windows_instance_name
}

output "windows_instance_private_ip" {
  description = "Private IP of the Windows EC2 instance"
  value       = aws_instance.windows_host.private_ip
}

output "windows_instance_id" {
  description = "Instance ID of the Windows EC2 instance"
  value       = aws_instance.windows_host.id
}

output "windows_availability_zone" {
  description = "Availability zone of the Windows EC2 instance"
  value       = aws_instance.windows_host.availability_zone
}

output "windows_instance_role" {
  description = "Role tag of the Windows EC2 instance"
  value       = var.windows_role_tag
}

# ---------------------------
# Ansible Inventory Format
# ---------------------------
output "ansible_inventory" {
  description = "Ansible inventory format for all instances"
  value       = <<-EOT
[checkmk_server]
${var.checkmk_instance_name} ansible_host=${aws_instance.checkmk_ec2_instance.private_ip} ansible_user=ubuntu

[linux_servers]
${var.linux_instance_name} ansible_host=${aws_instance.linux_ec2_instance.private_ip} ansible_user=ubuntu

[windows_servers]
${var.windows_instance_name} ansible_host=${aws_instance.windows_host.private_ip} ansible_user=Administrator ansible_connection=winrm ansible_winrm_transport=basic ansible_winrm_server_cert_validation=ignore

[all:vars]
ansible_ssh_private_key_file=~/.ssh/${var.key_name}.pem
ansible_port=22
EOT
}

# ---------------------------
# Summary Output
# ---------------------------
output "deployment_summary" {
  description = "Deployment summary for all instances"
  value       = <<-EOT

===========================================
DEPLOYMENT SUMMARY
===========================================

Checkmk Server:
  Name:           ${var.checkmk_instance_name}
  Instance ID:    ${aws_instance.checkmk_ec2_instance.id}
  Private IP:     ${aws_instance.checkmk_ec2_instance.private_ip}
  Instance Type:  ${var.checkmk_instance_type}
  AZ:             ${aws_instance.checkmk_ec2_instance.availability_zone}
  Role:           ${var.checkmk_role_tag}

Linux Server:
  Name:           ${var.linux_instance_name}
  Instance ID:    ${aws_instance.linux_ec2_instance.id}
  Private IP:     ${aws_instance.linux_ec2_instance.private_ip}
  Instance Type:  ${var.linux_instance_type}
  AZ:             ${aws_instance.linux_ec2_instance.availability_zone}
  Role:           ${var.linux_role_tag}

Windows Server:
  Name:           ${var.windows_instance_name}
  Instance ID:    ${aws_instance.windows_host.id}
  Private IP:     ${aws_instance.windows_host.private_ip}
  Instance Type:  ${var.windows_instance_type}
  AZ:             ${aws_instance.windows_host.availability_zone}
  Role:           ${var.windows_role_tag}

Project:        ${var.project_tag}
Environment:    ${var.environment_tag}
===========================================
EOT
}