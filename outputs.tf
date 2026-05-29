output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer — paste into browser to reach the app"
  value       = aws_lb.test.dns_name
}

output "cloudfront_domain" {
  description = "CloudFront URL for the static frontend"
  value       = "https://${aws_cloudfront_distribution.frontend.domain_name}"
}

output "rds_endpoint" {
  description = "RDS PostgreSQL connection endpoint (host:port)"
  value       = aws_db_instance.postgres.endpoint
  sensitive   = true
}

output "rds_db_name" {
  description = "Database name to use in the app connection string"
  value       = aws_db_instance.postgres.db_name
}

output "frontend_bucket_name" {
  description = "S3 bucket name — upload your built frontend here"
  value       = aws_s3_bucket.frontend.id
}

output "nat_gateway_ip" {
  description = "Public IP of the NAT Gateway — whitelist this in external services"
  value       = aws_eip.nat.public_ip
}

output "private_subnet_ids" {
  description = "Private subnet IDs used by EC2 and RDS"
  value       = [aws_subnet.private_1.id, aws_subnet.private_2.id]
}
