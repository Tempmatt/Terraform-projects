variable "web-name" {
  type = string
}


 resource "aws_instance" "webserver" {
  ami = "ami-0150ccaf51ab55a51"
  instance_type = "t2.micro"
  security_groups = [module.sg.sg-name]

  tags = {
    name = var.web-name
  }
  user_data = file("${path.module}/server-script.sh")
}


module "sg" {
  source = "../security-group"

}


module "eip-module" {
  source = "../eip"
  instn-id = aws_instance.webserver.id
}


output "web-ip" {
  value = aws_instance.webserver.private_ip
}


output "public-ip" {
  value = module.eip-module.eip-id
}