#variable "ami_id" {
#  description = "ami ID for EC2 instance" 
#  type = string  
#  default = "ami-02167eae61967e403"
#}

variable "instance_type" {
  description = "EC2 instance type" 
  type = string
  default = "t3.micro"
}