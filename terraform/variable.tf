# ==============================================================================
# General Settings (Applies to all)
# ==============================================================================

variable "key_name" {
  description = "EC2 key pair name for SSH access"
  default     = "monitoring-lab"
}

# ==============================================================================
#  Networking Configuration (Shared)
# ==============================================================================

variable "subnet_id" {
  description = "VPC subnet ID for the EC2 instance"
  default     = "subnet-02c2a57b6a1536a81"
}

variable "vpc_security_group_ids" {
  description = "List of security group IDs for EC2 instance"
  type        = list(string)
  default     = ["sg-0c2c98f16a1df0e4c"]
}

variable "associate_public_ip_address" {
  description = "Whether to associate a public IP with the EC2 instance"
  type        = bool
  default     = false
}

# ==============================================================================
#  Tags and Environment Metadata
# ==============================================================================

variable "environment_tag" {
  description = "Environment name (e.g., dev, staging, prod)"
  default     = "dev-lab"
}

variable "project_tag" {
  description = "Project name for tagging"
  default     = "checkmk-kt"
}

variable "checkmk_role_tag" {
  description = "Role tag for the Checkmk Linux EC2 instance"
  default     = "checkmk-server"
}

variable "linux_role_tag" {
  description = "Role tag for the Linux EC2 instance"
  default     = "linux-server"
}

variable "windows_role_tag" {
  description = "Role tag for the Windows EC2 instance"
  default     = "windows-server"
}

# ==============================================================================
# Metadata Service (IMDSv2)
# ==============================================================================

variable "metadata_http_tokens" {
  description = "Whether to enforce IMDSv2 ('required' or 'optional')"
  default     = "required"
}

variable "metadata_hop_limit" {
  description = "The hop limit for Instance Metadata Service"
  type        = number
  default     = 2
}

variable "metadata_http_endpoint" {
  description = "Enable or disable the Instance Metadata Service endpoint"
  default     = "enabled"
}

# ==============================================================================
# Checkmk (Linux) EC2 Configuration
# ==============================================================================

variable "checkmk_instance_name" {
  description = "Name tag for the Checkmk (Linux) EC2 instance"
  default     = "cmk-svr-kumar-lab"
}

variable "checkmk_instance_type" {
  description = "EC2 instance type for Checkmk server (e.g., t2.medium, t2.2xlarge)"
  default     = "t2.xlarge"
}

variable "checkmk_ami_id" {
  description = "AMI ID to use for Checkmk (e.g., Ubuntu 24.04 LTS for eu-central-1)"
  default     = "ami-02003f9f0fde924ea"
}

variable "checkmk_root_volume_size" {
  description = "Size of root EBS volume in GB for Checkmk"
  type        = number
  default     = 100
}

variable "checkmk_root_volume_type" {
  description = "Type of EBS volume for Checkmk (e.g., gp2, gp3)"
  default     = "gp2"
}

variable "checkmk_root_volume_delete_on_termination" {
  description = "Whether to delete the Checkmk volume when the instance is terminated"
  type        = bool
  default     = true
}

# ==============================================================================
# Linux EC2 Configuration
# ==============================================================================

variable "linux_instance_name" {
  description = "Name tag for the Linux EC2 instance"
  default     = "cmk-linux-kumar-lab"
}

variable "linux_instance_type" {
  description = "EC2 instance type for Linux server (e.g., t2.medium, t2.2xlarge)"
  default     = "t2.medium"
}

variable "linux_ami_id" {
  description = "AMI ID to use for Linux server (e.g., Ubuntu 24.04 LTS for eu-central-1)"
  default     = "ami-02003f9f0fde924ea"
}

variable "linux_root_volume_size" {
  description = "Size of root EBS volume in GB for Linux server"
  type        = number
  default     = 50
}

variable "linux_root_volume_type" {
  description = "Type of EBS volume for Linux server (e.g., gp2, gp3)"
  default     = "gp2"
}

variable "linux_root_volume_delete_on_termination" {
  description = "Whether to delete the Linux volume when the instance is terminated"
  type        = bool
  default     = true
}

# ==============================================================================
# Windows EC2 Configuration
# ==============================================================================

variable "windows_instance_name" {
  description = "Name tag for the Windows EC2 instance"
  default     = "cmk-win-kumar-lab"
}

variable "windows_instance_type" {
  description = "EC2 type for Windows host"
  default     = "t2.medium"
}

variable "windows_ami_id" {
  description = "AMI ID for Windows Server (e.g., 2022 Base)"
  default     = "ami-011f02488a15e1ba5"
}

variable "windows_root_volume_size" {
  description = "Root volume size (GB) for Windows EC2"
  type        = number
  default     = 50
}

variable "windows_root_volume_type" {
  description = "Type of EBS volume for Windows (e.g., gp2, gp3)"
  default     = "gp2"
}

variable "windows_root_volume_delete_on_termination" {
  description = "Whether to delete the Windows volume when the instance is terminated"
  type        = bool
  default     = true
}