

variable "instn-id" {
  type = string
}


resource "aws_eip" "staticip" {
  instance = var.instn-id
  
}

output "eip-id" {
  value = aws_eip.staticip.public_ip
}