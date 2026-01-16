module "network" {
  source             = "../../modules/network"
  vpc_cidr           = "10.0.0.0/16"
  public_subnet_cidr = "10.0.1.0/24"
  availability_zone  = "ap-northeast-1a"
  project            = var.project
}

module "securitygroup" {
  source             = "../../modules/securitygroup"
  project            = var.project
  vpc_id             = module.network.vpc_id
}

module "ec2" {
  source                  = "../../modules/ec2"
  vpc_id                  = module.network.vpc_id
  vpc_cider               = "10.0.0.0/16"
  public_subnet_id        = module.network.public_subnet_id
  public_ec2_sg_id        = module.securitygroup.ec2_public_sg_id
  project                 = var.project
  instance_type           = "t3.micro"
  ami_id                  = var.ami_id
  key_name                = null
}