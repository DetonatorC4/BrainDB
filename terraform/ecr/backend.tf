terraform {
  backend "s3" {
    bucket       = "braindb-remote-backend-bucket"
    region       = "ap-south-1"
    key          = "ecr-tf/terraform.tfstate"
    encrypt      = true
    use_lockfile = true
  }
}
