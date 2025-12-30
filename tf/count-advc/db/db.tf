variable "server-name" {
  type = list(string)
}


resource "aws_instance" "db-server" {
  ami = "ami-0150ccaf51ab55a51"
  instance_type = "t2.micro"
  count = length(var.server-name)

  tags = {
    Name = var.server-name[count.index]
  }
}


output "private-ip" {
  value = aws_instance.db-server.*.private_ip
}