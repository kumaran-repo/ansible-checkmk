# ------------------------------------------------------------------------------
# AWS Provider Configuration
# This configures the AWS provider with the required region and credentials.
# ------------------------------------------------------------------------------

provider "aws" {
  # AWS region to deploy resources in
  region = "eu-central-1" # Frankfurt

  # Named profile from ~/.aws/config (uses AWS SSO in this case)
  profile = "aws-sso"
}
