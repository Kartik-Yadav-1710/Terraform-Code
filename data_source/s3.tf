resource "aws_s3_bucket" "my-bucket" {

  bucket = "ai-powered-devops-bucket"
  tags = {
    name        = "ai-powered-devops-bucket"
    Environment = "dev"

  }
}