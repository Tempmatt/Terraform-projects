provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "myfirstterraform-instance" {
  ami = "ami-0150ccaf51ab55a51"
  instance_type = "t2.micro"
}

resource "aws_eip" "elasticip" {
  instance = aws_instance.myfirstterraform-instance.id
}

output "EIP" {
  value = aws_eip.elasticip.public_ip
}