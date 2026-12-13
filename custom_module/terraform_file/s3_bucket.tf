resource "aws_s3_bucket" "custom_bucket" {
    bucket = "${var.custom_env}-bucket"
    
    tags = {
      Name = "${var.custom_env}-bucket"
      Environment = var.custom_env
    }
}