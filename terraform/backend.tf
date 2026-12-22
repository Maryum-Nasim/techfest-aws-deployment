terraform {
  backend "s3" {
    bucket       = "lab15-tfstate-maryum-2026"
    key          = "techfest/terraform.tfstate"
    region       = "ap-southeast-1"
    encrypt      = true
    use_lockfile = true
  }
}