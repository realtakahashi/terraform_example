terraform {
  backend "s3" {
    bucket         = "example-terraform-state-bucket-test"
    key            = "envs/stg/terraform.tfstate"
    region         = "ap-northeast-1"
    encrypt        = true
  }
}
