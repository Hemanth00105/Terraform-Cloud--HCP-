# Create EC2 Instance - Amazon2 Linux
resource "aws_instance" "Terraform-EC2" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name      = "grafna"

  user_data = file("apache-install.sh")

  vpc_security_group_ids = [
    aws_security_group.vpc-ssh.id,
    aws_security_group.vpc-web.id
  ]

  tags = {
    Name = "Terraform-EC2"
  }
}
