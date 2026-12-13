# Create a VPC Network
resource "aws_vpc" "custom_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "${var.custom_env}-vpc"
    Environment = var.custom_env
  }
}

# Create a Private Subnet
resource "aws_subnet" "custom_private_subnet" {
   vpc_id = aws_vpc.custom_vpc.id
   cidr_block = "10.0.1.0/24"

   tags = {
     Name = "${var.custom_env}-Private-Subnet"
     Environment = var.custom_env
   }
}

# Create a Public Subnet
resource "aws_subnet" "custom_public_subnet" {
   vpc_id = aws_vpc.custom_vpc.id
   cidr_block = "10.0.2.0/24"
   
   tags = {
     Name = "${var.custom_env}-Public-Subnet"
     Environment = var.custom_env
   }
}

# Create Internet Gateway (IGW)
resource "aws_internet_gateway" "custom_igw" {
   vpc_id = aws_vpc.custom_vpc.id

   tags = {
    Name = "${var.custom_env}-igw"
    Environment = var.custom_env
   }
}

# Create Route Table
resource "aws_route_table" "custom_route_table" {
    vpc_id = aws_vpc.custom_vpc.id
    route {
       gateway_id = aws_internet_gateway.custom_igw.id
       cidr_block = "0.0.0.0/0"
    }

  tags = {
    Name = "${var.custom_env}-route-table"
    Environment = var.custom_env
   }
}

# Associate route_table with public_subnet
resource "aws_route_table_association" "custom_public_subnet" {
    subnet_id = aws_subnet.custom_public_subnet.id
    route_table_id = aws_route_table.custom_route_table.id
}

# Create a Security group
resource "aws_security_group" "custom_security_group" {
    vpc_id = aws_vpc.custom_vpc.id

# Inbound rule for HTTP
 ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
 }

 # Outbound rule
 egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
 }

   tags = {
    Name = "${var.custom_env}-security-group"
    Environment = var.custom_env
  }
}

# key Pair
resource "aws_key_pair" "custom_key" {
    key_name = "custom_terra_key"
    public_key = file ("terraform_file/custom_terra_key.pub")
}

# Create EC2 Instance
resource "aws_instance" "custom-instance" {

   count = var.custom_count       # Meta Argument - Fixed Value Given

  #  for_each = tomap ({              # Meta Argument
  #   Prod-EC2-Instance = "t3.micro"
  #   Dev-EC2-Instance = "t3_micro"
  #   Stg-EC2-Instance = "t3_micro"
  # }) 

    ami = var.custom_ami_id
   # instance_type = each.value 
    instance_type = var.custom_instance_type
    subnet_id = aws_subnet.custom_public_subnet.id
    key_name = aws_key_pair.custom_key.key_name
    vpc_security_group_ids = [aws_security_group.custom_security_group.id]

  # Explicitly assign a public IPv4 address
  associate_public_ip_address = true

root_block_device {
    volume_size = var.custom_volume_size
    volume_type = "gp3"
}

  tags = {
    Name = "${var.custom_env}-EC2-Instance"
    Environment = var.custom_env
  }

 # tags = {
 #   Name = each.key
 #   Environment = var.custom_env
 # }
}