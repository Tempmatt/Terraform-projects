variable "ingress-sg" {
  type = list(number)
  default = [ 80,443 ]
}

variable "egress-sg" {
  type = list(number)
  default = [ 80,443]
}


resource "aws_security_group" "sectraffic" {
  name = "Allow HTTP"

  dynamic "ingress" {
    iterator = port
    for_each = var.ingress-sg
    content {
      from_port = port.value
      to_port = port.value
      protocol = "TCP"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }

  dynamic "egress" {
    iterator = port
    for_each = var.egress-sg
    content {
      from_port = port.value
      to_port = port.value
      protocol = "TCP"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }
}

output "sg-name" {
  value = aws_security_group.sectraffic.name
}