module "nat" {
  source          = "app.terraform.io/CloudGrouptfe/nat/aws"
  version         = "1.0.0"
  env             = module.network.env
  Public_Subnet_1 = module.network.PublicSubnet-1
  vpc_name        = module.network.vpcname
}
