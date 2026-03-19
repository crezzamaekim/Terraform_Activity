provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "example" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = aws_subnet.subnet1.id

  depends_on = [
    aws_vpc.main,
    aws_subnet.subnet1
  ]

  tags = {
    Name = "TerraformInVPC"
  }
}