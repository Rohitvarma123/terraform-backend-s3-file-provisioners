resource "aws_instance" "web" {
ami = "ami-06259b63260eddc13"
instance_type = "t3.micro"
tags = {
Name = "terra"
}
}
