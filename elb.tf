module "elb" {
  source         = "app.terraform.io/CloudGrouptfe/elb/aws"
  version        = "1.0.0"
  env            = module.network.env
  tgname         = "Polaris-TG"
  vpc_id         = module.network.vpc_id
  PrivateServers = module.instance.privarteinstance
  PublicServers  = module.instance.Publicinstance
  nlbname        = "polaris-nlb"
  Public_subnets = module.network.PublicSubnetIDs
  sg_id          = module.security.sg_id
}
