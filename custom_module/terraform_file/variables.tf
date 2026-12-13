variable "custom_env" {
  description = "The Environment for my Infrastructure"
  type = string
}

variable "custom_count" {
    description = "Number of EC2 Count"
    type = number
}

variable "custom_instance_type" {
  description = "My Instance type"
  type = string
 }

variable "custom_ami_id" {
  description = "My ami ID"
  type = string
}

variable "custom_volume_size" {
    description = "My Volume Size"
    type = number
}