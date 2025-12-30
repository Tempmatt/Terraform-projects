provider "aws" {
  region = "us-east-1"
}

variable "vpcname" {
    type = string
    description = "Give your vpc a name"
}

variable "cidr-id" {
  type = string
  default = "192.168.0.0/24"
}

resource "aws_vpc" "TerraformVPC" {
  cidr_block = var.cidr-id

  tags = {
    name = var.vpcname
  }
}
