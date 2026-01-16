variable "region" {
  description = "AWS region to create the state bucket in"
  type        = string
  default     = "ap-northeast-1"
}

variable "bucket_name" {
  description = "The name of the S3 bucket that will store Terraform state"
  type        = string
  default     = "example-terraform-state-bucket-test"
}
