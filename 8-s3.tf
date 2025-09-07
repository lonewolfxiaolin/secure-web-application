resource "aws_s3_bucket" "musashi" {
  bucket = "sonwukong"

  tags = {
    Name        = "Son Wukong"
    Environment = "Dev"
  }
}

resource "aws_s3_object" "menu_theme" {
  bucket       = aws_s3_bucket.musashi.id
  key          = "menu-theme.mp3"
  source       = "Onimusha 2 main menu theme.mp3"
  content_type = "audio/mpeg"
}


# IAM policy and permissions
resource "aws_s3_bucket_public_access_block" "allow_public" {
  bucket = aws_s3_bucket.musashi.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "public_read_policy" {
  bucket = aws_s3_bucket.musashi.id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect    = "Allow",
      Principal = "*",
      Action    = ["s3:GetObject"],
      Resource  = "arn:aws:s3:::sonwukong/*"
    }]
  })
}
