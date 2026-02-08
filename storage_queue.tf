resource "aws_sqs_queue" "orders_queue" {
  name                      = "${var.project_name}-orders-queue"
  tags                      = { Name = "${var.project_name}-sqs" }
}

resource "random_id" "bucket_suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "logs" {
  bucket        = "${var.project_name}-logs-${random_id.bucket_suffix.hex}"
  force_destroy = true
  tags          = { Name = "${var.project_name}-s3-logs" }
}