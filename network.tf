module "network" {
  source            = "app.terraform.io/CloudGrouptfe/network/aws"
  version           = "1.0.0"
  vpc_cidr          = "172.25.0.0/16"
  vpc_name          = "Polaris"
  publicsubnetcidr  = ["172.25.1.0/24", "172.25.2.0/24", "172.25.3.0/24"]
  az                = ["ap-south-1a", "ap-south-1b", "ap-south-1c"]
  privatesubnetcidr = ["172.25.10.0/24", "172.25.20.0/24", "172.25.30.0/24", "172.25.40.0/24"]
  owner             = "Polaris"
  env               = "Prod"
  NGW               = module.nat.ngw_id
}
