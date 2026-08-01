module "networking" {
  source = "./modules/networking"
  aws_region = var.aws_region 
  vpc_cidr = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr

}

module "compute" {
  source = "./modules/compute"

  subnet_id = module.networking.public_subnet_id
  security_group_id = module.networking.security_group_id
}