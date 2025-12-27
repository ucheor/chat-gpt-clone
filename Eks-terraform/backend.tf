terraform {
  backend "s3" {
    bucket = "chatgpt-terraform-eks" 
    key    = "EKS/terraform.tfstate"
    region = "us-east-1"
  }
}
