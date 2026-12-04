# Create EC2 Instance - Amazon2 Linux
resource "aws_instance" "Terraform-EC2" {
   ami          = data.aws_ami.amzlinux.id
   instance_type = var.instance_type
   key_name      = "grafana"
   user_data - file("apache-install.sh")
   vpc security group ids - |aws_security_group.vpc-ssh.id, aws security group.vpc.web.id|
   tags - {
    "Name" - "Terraform Cloud--HCP"
  }
}
