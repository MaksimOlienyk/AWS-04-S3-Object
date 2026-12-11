resource "aws_s3_bucket" "files" {
  bucket_prefix = "lab04-files-"

}
resource "aws_s3_bucket_public_access_block" "files" {
  bucket                  = aws_s3_bucket.files.id
  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

resource "aws_s3_object" "message" {
  bucket       = aws_s3_bucket.files.id
  key          = "message.txt"
  source       = "${path.module}/message.txt"
  source_hash  = filemd5("${path.module}/message.txt")
  content_type = "text/plain; charset=utf-8"
}
output "bucket" {
  value = aws_s3_bucket.files.id
}
output "object_uri" {
  value = "s3://${aws_s3_bucket.files.id}/${aws_s3_object.message.key}"
}
