resource "aws_s3_bucket" "vulnerable_bucket" {
  bucket = "wiz-test-blocked-bucket"
  
  # POLICY VIOLATION: Public Read access
  acl    = "public-read" 

  tags = {
    Environment = "Dev"
  }
}

# POLICY VIOLATION: Explicitly allowing all principals (Public)
resource "aws_s3_bucket_policy" "allow_access" {
  bucket = aws_s3_bucket.vulnerable_bucket.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicRead"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.vulnerable_bucket.arn}/*"
      },
    ]
  })
}
