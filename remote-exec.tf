resource "aws_instance" "web9" {

  ami           = "ami-06f8da1054b3a0dd7"
  instance_type = "t3.micro"

  key_name = "crowdsec"

  tags = {
    Name = "remote-exec-demo"
  }

  connection {

    type = "ssh"

    user = "ec2-user"

    private_key = file("../crowdsec.pem")

    host = self.public_ip

  }

  provisioner "remote-exec" {

    inline = [

      "sudo yum update -y",

      "sudo yum install nginx -y",

      "sudo systemctl start nginx",

      "sudo systemctl enable nginx"

    ]

  }

}
