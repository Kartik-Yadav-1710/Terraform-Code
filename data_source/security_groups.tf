resource "aws_security_group" "nginx-sg" {
  vpc_id = aws_vpc.my-vpc.id # Interpolation

  # Inbound rule for HTTP
  ingress {
     from_port = 80  #HTTP/nginx port
     to_port = 80  #HTTP/nginx port
     protocol = "tcp"  #TCP protocol
     cidr_blocks = ["0.0.0.0/0"]  #Allow from all IPs
  }

  # Outbound rule
  egress {
     from_port = 0  #All ports
     to_port = 0  #All ports
     protocol = "-1"  #All protocols
     cidr_blocks = ["0.0.0.0/0"]  #Allow from all IPs
  }

  tags = {
    Name = "nginx-sg"
  }
}