provider "aws" {
region="eu-west-1"
}

resource "aws_s3_bucket" "bucket1" {
bucket = var.bucketname
}

variable "bucketname"{
  type = string
  description = "The bucket name to deploy resources"

  validation {
    condition     = can(regex("^lkm-*|^terraform-*", var.bucketname))
    error_message = <<EOT
	Error: BucketName should start with lkm-  or terraform-.
	 Options:
		- lkm-<name>-<date>
		- terraform-<name>-<date>
  EOT
  }
  
  validation {
    condition     = length(var.bucketname) <= 20
    error_message = "Error: cannot have more than 20 character."
  }

}
