resource "aws_instance" "web1" {

  ami           = "ami-06259b63260eddc13"
  instance_type = "t3.micro"

  key_name = "crowdsec"

  tags = {
    Name = "file-provisioner"
  }

  connection {
    type        = "ssh"
    user        = "ubuntu"
    private_key = file("../crowdsec.pem")
    host        = self.public_ip
  }

  provisioner "file" {
    source      = "../index.html"
    destination = "/home/ubuntu/index.html"
  }

}
