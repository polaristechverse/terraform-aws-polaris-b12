module "instance" {
  source  = "app.terraform.io/CloudGrouptfe/instance/aws"
  version = "1.0.0"
  env     = module.network.env
  ami = {
    "us-east-1"  = "ami-0ec10929233384c7f"
    "ap-south-1" = "ami-05d2d839d4f73aafb"
    "ap-south-2" = "ami-070e5bd3ff10324f8 "
    "us-east-2"  = "ami-07062e2a343acc423"
  }
  key = {
    "us-east-1"  = "Desktop_key"
    "ap-south-1" = "Laptop_key"
    "ap-south-2" = "Desktop_Key"
    "us-east-2"  = "DeskTop_Key"
  }
  instance_type = "t3.micro"
  publicsubnet  = module.network.PublicSubnetIDs
  privatesubnet = module.network.PrivateSubnetIDs
  sg_id         = module.security.sg_id
  region        = var.region
  vpc_name      = module.network.vpcname
  depends_on    = [module.network]
}
