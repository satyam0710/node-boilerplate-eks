terraform {
  backend "s3" {
    bucket         = "demo-app-infra-123"
    use_lockfile   = true
    key            = "demo-app/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
  }
}
