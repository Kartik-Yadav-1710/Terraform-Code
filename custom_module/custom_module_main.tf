module "Dev_infra" {

    source = "./terraform_file"
    custom_env = "dev"
    custom_count = 2
    custom_instance_type = "t3.micro"
    custom_ami_id = "ami-03a23d9d58ea08615"
    custom_volume_size = 10

}

module "Stg_infra" {

    source = "./terraform_file"
    custom_env = "stg"
    custom_count = 4
    custom_instance_type = "t3.small"
    custom_ami_id = "ami-03a23d9d58ea08615"
    custom_volume_size = 12

}

module "Prod_infra" {

    source = "./terraform_file"
    custom_env = "prod"
    custom_count = 3
    custom_instance_type = "t3.medium"
    custom_ami_id = "ami-03a23d9d58ea08615"
    custom_volume_size = 15

}