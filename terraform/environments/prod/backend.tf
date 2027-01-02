terraform {
  backend "s3" {
    bucket       = "REPLACE-WITH-YOUR-S3-BUCKET-NAME"
    key          = "prod/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
