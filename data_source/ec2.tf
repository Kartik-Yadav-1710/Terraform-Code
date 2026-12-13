resource "aws_key_pair" "my-key" {
    key_name = "my-terra-key"
    public_key = file("terra-key.pub")
}

#Data Source Concept
data "aws_ami" "name" {
  owners = ["amazon"]
  most_recent = true
}

output "aws_ami" {
  value = data.aws_ami.name.id
}

resource "aws_instance" "my-nginx-server" {
  ami           = data.aws_ami.name.id #Data Source Concept
  instance_type = var.instance_type
  subnet_id     = aws_subnet.my-public-subnet.id
  vpc_security_group_ids = [aws_security_group.nginx-sg.id]
  key_name = aws_key_pair.my-key.key_name

  # Explicitly assign a public IPv4 address
  associate_public_ip_address = true
  
  root_block_device {
    volume_size = 10
    volume_type = "gp3"
  }
  
  user_data = <<-E0F
              #!/bin/bash
              sudo apt-get update -y
              sudo apt install nginx -y
              sudo systemctl start nginx
              E0F

  tags = {
    Name = "my-nginx-server"
  }
}