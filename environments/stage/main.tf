module "vpc" {
  source = "/workspaces/Multi-Environment-Terraform-Setup/modules/vpc"

  vpc_cidr    = var.vpc_cidr
  subnet_cidr = var.subnet_cidr
  env         = "stage"
}

module "ec2" {
  source = "/workspaces/Multi-Environment-Terraform-Setup/modules/ec2"

  ami           = var.ami
  instance_type = var.instance_type
  subnet_id     = module.vpc.subnet_id
  vpc_id        = module.vpc.vpc_id
  env           = "stage"
}
