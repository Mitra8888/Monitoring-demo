terraform {
  backend "s3" {
    bucket = "monitoring-demo-8888"
    key    = "terrafrom/backend"
    region = "us-east-1"
  }
}