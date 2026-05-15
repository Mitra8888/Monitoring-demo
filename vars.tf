variable "region" {
  description = "AWS region to deploy resources"
  default     = "us-east-1"
}

variable "amiID" {
  default = {
    us-east-1 = "ami-05cf1e9f73fbad2e2"
  }
}
variable "key_name" {
  default = "monitoring"
}
variable "s3_bucket" {
  default = "monitoring-demo-8888"
}
variable "zone" {
  default = "us-east-1a"
}
variable "public_key_path" {
  default = "./monitoring.pub"
}