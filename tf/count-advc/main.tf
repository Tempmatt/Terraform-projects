provider "aws" {
  region = "us-east-1"
}



module "server" {
  source = "./db"
  server-name = ["mysql","oracle","mariadb"]
}

output "p-ip" {
  value = module.server.private-ip
}