provider "aws" {
  region = "us-east-1"
}

variable "ec2names" {
  type = map
  default = {
    web1 = "webserver"
    web2 = "Db-server"
  }
}


module "web-module" {
  source = "./web"
  web-name = var.ec2names["web1"]
}


module "db-module" {
  source = "./db"
  db-name = var.ec2names["web2"]
}


output "public-ip" {
  value = module.web-module.public-ip
}

output "private-ip" {
  value = module.web-module.web-ip
}