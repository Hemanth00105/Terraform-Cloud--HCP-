output "vpc_id" {
  description = "ID of the created VPC."
  value       = aws_vpc.main.id
}

output "ec2_instance_id" {
  description = "ID of the created EC2 instance."
  value       = aws_instance.main.id
}

output "ec2_public_ip" {
  description = "Public IP address of the EC2 instance."
  value       = aws_instance.main.public_ip
}

output "s3_bucket_name" {
  description = "Name of the created S3 bucket."
  value       = aws_s3_bucket.main.bucket
}
