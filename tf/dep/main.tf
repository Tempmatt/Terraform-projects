provider "aws" {
  region = "us-east-1"
}

#adding dependencies

resource "aws_instance" "webserver" {
  ami = "ami-0150ccaf51ab55a51"
  instance_type = "t2.micro"

  depends_on = [aws_instance.db-server]  
}

resource "aws_instance" "db-server" {
  ami = "ami-0150ccaf51ab55a51"
  instance_type = "t2.micro"
}