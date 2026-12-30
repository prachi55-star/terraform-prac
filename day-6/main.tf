resource "aws_instance" "example" {
  ami                    = "ami-01db8f4b2075bac3c"
  instance_type          = "t3.micro"
  key_name               = "new"
  vpc_security_group_ids = ["sg-0dc7bd453279ce820"]

  provisioner "file" {
    source      = "hello.txt"
    destination = "/home/ubuntu/hello.txt"
  }

  provisioner "local-exec" {
    command = "echo ${self.private_ip} >> private_ips.txt"
  }

  connection {
    type        = "ssh"
    user        = "ubuntu"
    private_key = file("${path.module}/new.pem")
    host        = self.public_ip
  }

  provisioner "remote-exec" {
    inline = [
      "sudo apt update -y",
      "sudo apt install apache2 -y",
      "sudo systemctl start apache2",
      "sudo systemctl enable apache2"
    ]
  }
}