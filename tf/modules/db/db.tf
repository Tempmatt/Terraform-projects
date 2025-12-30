variable "db-name" {
  type = string
}


resource "aws_instance" "db-server" {
  ami = "ami-0150ccaf51ab55a51"
  instance_type = "t2.micro"
  security_groups = [module.sg.sg-name]

  tags = {
    name = var.db-name
  }
}

module "sg" {
  source = "../security-group"
}


output "private-ip" {
  value = aws_instance.db-server.private_ip
}