terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_s3_bucket" "app_data" {
  bucket = "my-unique-app-data-bucket-${var.environment}"

  tags = {
    Name        = "AppData"
    Environment = var.environment
  }
}

resource "aws_s3_bucket_acl" "app_data_acl" {
  bucket = aws_s3_bucket.app_data.id
  acl    = "private"
}

resource "aws_instance" "web_server" {
  ami           = "ami-0c55b159cbfafe1f0" # Amazon Linux 2 (Example AMI)
  instance_type = "t2.micro"

  tags = {
    Name = "WebServer"
    # Missing 'Environment' tag on purpose to test Policy Compliance challenge
  }
}
