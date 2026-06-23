terraform {
  backend "s3" {
    bucket = "deva-lab-terraform-state"
    key    = "terraform-aws-lab/terraform.tfstate"
    region = "ap-south-1"
  }
}