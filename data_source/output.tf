output "public_ip" {
   description = "The Public IP address of my EC2 Instance"
   value = aws_instance.my-nginx-server.public_ip
}

output "instance_URL" {
   description = "The URL to access my server"
   value = "http://${aws_instance.my-nginx-server.public_ip}"
}