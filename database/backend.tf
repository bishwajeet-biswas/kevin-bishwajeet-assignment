
terraform {
  backend "s3" {
    bucket         = "gtn-candidate-tfstate-bucket"
    key            = "rds_assessment.tfstate" # trubit/aws-dev-account/dev/
    region         = "us-east-2"
  }
}