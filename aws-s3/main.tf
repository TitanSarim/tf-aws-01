terraform {
    required_providers {
      aws = {
        source = "hashicorp/aws"
        version = "5.54.1"
      }
      random = {
        source = "hashicorp/random"
        version = "3.6.2"
      }
    }
}

provider "aws" {
  region = var.region
}

resource "random_id" "rand_id"{
  byte_length = 8
}

resource "aws_s3_bucket" "tf_bucket" {
  bucket = "tf-bucket-${random_id.rand_id.hex}"
  tags = {
    Name = "My S3 Bucket"
  }
}

resource "aws_s3_bucket_object" "tf_bucket_object" {
  bucket = aws_s3_bucket.tf_bucket.bucket
  source = "./tfFile.txt"
  key = "tfTest.txt"
}

output "name" {
  value = random_id.rand_id.hex
}