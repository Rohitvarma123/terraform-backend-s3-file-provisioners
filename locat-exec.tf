resource "aws_instance" "web123" {

  ami           = "ami-06f8da1054b3a0dd7"
  instance_type = "t3.micro"

  tags = {
    Name = "local-exec-demo"
  }

  provisioner "local-exec" {

    command = "echo ${self.public_ip} > ip.txt"

  }

}
