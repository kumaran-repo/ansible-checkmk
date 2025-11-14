# ------------------------------------------------------------------------------
# AWS EC2 Instance Provisioning for Checkmk Monitoring
# ------------------------------------------------------------------------------

# --------------------------
# Checkmk EC2 (Ubuntu)
# --------------------------
resource "aws_instance" "checkmk_ec2_instance" {
  ami                         = var.checkmk_ami_id
  instance_type               = var.checkmk_instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = var.vpc_security_group_ids
  associate_public_ip_address = var.associate_public_ip_address
  key_name                    = var.key_name

  root_block_device {
    volume_size           = var.checkmk_root_volume_size
    volume_type           = var.checkmk_root_volume_type
    delete_on_termination = var.checkmk_root_volume_delete_on_termination
  }

  metadata_options {
    http_tokens                 = var.metadata_http_tokens
    http_put_response_hop_limit = var.metadata_hop_limit
    http_endpoint               = var.metadata_http_endpoint
  }

  tags = {
    Name        = var.checkmk_instance_name
    Role        = var.checkmk_role_tag
    Environment = var.environment_tag
    Project     = var.project_tag
  }
}

# --------------------------
# Linux EC2 (Ubuntu)
# --------------------------
resource "aws_instance" "linux_ec2_instance" {
  ami                         = var.linux_ami_id
  instance_type               = var.linux_instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = var.vpc_security_group_ids
  associate_public_ip_address = var.associate_public_ip_address
  key_name                    = var.key_name

  root_block_device {
    volume_size           = var.linux_root_volume_size
    volume_type           = var.linux_root_volume_type
    delete_on_termination = var.linux_root_volume_delete_on_termination
  }

  metadata_options {
    http_tokens                 = var.metadata_http_tokens
    http_put_response_hop_limit = var.metadata_hop_limit
    http_endpoint               = var.metadata_http_endpoint
  }

  tags = {
    Name        = var.linux_instance_name
    Role        = var.linux_role_tag
    Environment = var.environment_tag
    Project     = var.project_tag
  }
}

# --------------------------
# Windows EC2 Host
# --------------------------
resource "aws_instance" "windows_host" {
  ami                         = var.windows_ami_id
  instance_type               = var.windows_instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = var.vpc_security_group_ids
  associate_public_ip_address = var.associate_public_ip_address
  key_name                    = var.key_name

  root_block_device {
    volume_size           = var.windows_root_volume_size
    volume_type           = var.windows_root_volume_type
    delete_on_termination = var.windows_root_volume_delete_on_termination
  }

  metadata_options {
    http_tokens                 = var.metadata_http_tokens
    http_put_response_hop_limit = var.metadata_hop_limit
    http_endpoint               = var.metadata_http_endpoint
  }

  user_data = file("${path.module}/scripts/bootstrap_winrm.ps1")

  tags = {
    Name        = var.windows_instance_name
    Role        = var.windows_role_tag
    Environment = var.environment_tag
    Project     = var.project_tag
  }
}