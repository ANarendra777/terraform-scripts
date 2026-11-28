
# Creating bucket

resource "aws_s3_bucket" "my_bucket" {
  bucket = "narendra-terraform-s3-2026-unique123"

  tags = {
    Name        = "Terraform-S3-Bucket"
  }
}


# Uploading object into this bucket

resource "aws_s3_object" "object" {
  bucket = "narendra-terraform-s3-2026-unique123"
  key    = "main.tf"
  source = "C:/Users/amarn/OneDrive/Desktop/Terraform/s3/main.tf"

  # The filemd5() function is available in Terraform 0.11.12 and later
  # For Terraform 0.11.11 and earlier, use the md5() function and the file() function:
  # etag = "${md5(file("path/to/file"))}"
  etag = filemd5("C:/Users/amarn/OneDrive/Desktop/Terraform/s3/main.tf")
}
