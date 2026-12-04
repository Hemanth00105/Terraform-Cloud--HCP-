variable "instance_type" {
  description = "EC2 instance type to launch."
  type        = string
  default     = "t3.micro"
}

variable "bucket_name_prefix" {
  description = "Lowercase, globally unique prefix for the S3 bucket name."
  type        = string
  default     = "hemanth-terraform-cloud"

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{1,30}[a-z0-9]$", var.bucket_name_prefix))
    error_message = "The bucket name prefix must be 3-32 characters, lowercase letters, numbers, and hyphens, and start and end with a letter or number."
  }
}

variable "ssh_allowed_cidr" {
  description = "Optional CIDR allowed to SSH to the EC2 instance (for example, your public IP followed by /32). Leave null to disable inbound SSH."
  type        = string
  default     = null
  nullable    = true
}
