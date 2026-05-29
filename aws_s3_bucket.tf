resource "aws_s3_bucket" "lb_logs" {
  bucket = "my-lb-access-logs-bucket-${random_id.random.hex}"
}

resource "random_id" "random" {
  byte_length = 8
}