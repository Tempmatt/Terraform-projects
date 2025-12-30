provider "aws" {
  region = "us-east-1"
}


resource "aws_instance" "db-server" {
  ami = "ami-0150ccaf51ab55a51"
  instance_type = "t2.micro"
  count = 3
  for_each = toset([])
}