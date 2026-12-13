 output "public_ip" {
    description = "Public IP Address of my Instance"
    value = aws_instance.custom-instance[*].public_ip #[*] Use this if EC2 count is more than 1
 }

# output "public_ip" {
#    description = "Public IP Address of my Instance"
#    value = [
#        for instance in aws_instance.custom-instance : instance.public_ip
#    ]
#}