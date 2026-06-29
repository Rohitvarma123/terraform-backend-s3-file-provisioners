terraform {

backend "s3" {

bucket = "s3-bucket-terraform-state-bucket"

key = "terraform/dev/terraform.tfstate"

region = "ap-southeast-2"

profile = "default"

}

}
