#------------------------------------------------- VPC -------------------------------------------------
module "vpc" {
  source                  = "./modules/networking-vpc"
  vpc_name                = var.vpc_name
  project_id              = var.project_id
  auto_create_subnetworks = false
}

module "subnet" {
  source                    = "./modules/networking-subnetwork"
  subnet_name               = var.subnet_name
  vpc_self_link             = module.vpc.vpc_self_link
  region                    = var.default_region
  ip_cidr_range             = var.ip_range
  project_id                = var.project_id
  private_ip_google_access  = true
  secondary_ip_range        = var.secondary_ip_ranges
}

module "psc_subnet_uc1" {
  source                  = "./modules/networking-subnetwork"
  subnet_name             = "mchat-psc-subnet"
  vpc_self_link           = module.sb_vpc.vpc_self_link
  region                  = var.default_region
  ip_cidr_range           = "10.99.92.0/22"
  project_id              = var.sb_project_id
  purpose                 = "PRIVATE_SERVICE_CONNECT"
  depends_on = [ module.sb_vpc ]
}

module "psc_proxy_subnet_uc1" {
  source                  = "./modules/networking-subnetwork"
  subnet_name             = "proxy-subnet-uc1"
  vpc_self_link           = module.sb_vpc.vpc_self_link
  region                  = var.default_region
  ip_cidr_range           = "10.99.98.0/24"
  project_id              = var.sb_project_id
  purpose                 = "REGIONAL_MANAGED_PROXY"
  role                    = "ACTIVE"
  depends_on = [ module.sb_vpc ]
}

module "psc_proxy_subnet_nb_uc1" {
  source                  = "./modules/networking-subnetwork"
  subnet_name             = "proxy-subnet-nb-uc1"
  vpc_self_link           = module.nb_vpc.vpc_self_link
  region                  = var.default_region
  ip_cidr_range           = "10.99.100.0/24"
  project_id              = var.nb_project_id
  purpose                 = "REGIONAL_MANAGED_PROXY"
  role                    = "ACTIVE"
  depends_on = [ module.nb_vpc ]
}


module "nb_subnet_uc1" {
  source                  = "./modules/networking-subnetwork"
  subnet_name             = var.nb_default_subnet_name
  vpc_self_link           = module.nb_vpc.vpc_self_link
  region                  = var.default_region
  ip_cidr_range           = "192.168.101.0/24"
  project_id              = var.nb_project_id
  private_ip_google_access = true  
  depends_on = [ module.nb_vpc ]
}



## Apigee X

# module "apigee_organization_uc1" {
#   source              = "./modules/apigee-x-organization"
#   project_id          = var.nb_project_id
#   region              = var.default_region  
#   authorized_network  = module.nb_vpc.vpc_self_link
# }

# module "apigee_instance_uc1" {
#   source                    = "./modules/apigee-x-instance"
#   region                    = var.default_region
#   apigee_org_id             = module.apigee_organization_uc1.apigee_org_id
#   instance_name             = "apigee-mchat-dev-uc1"
#   disk_encryption_key_name  = ""
# }



# module "gcs_bucket" {
#   source          = "./modules/cloud-storage"
#   bucket_name     = "bcc-ms-tarjeta"
#   location        = "US"
#   enable_versioning = true
#   cors_origin     = ["*"]
#   cors_method     = ["GET", "POST"]
#   cors_max_age    = 3600
#   # labels          = {
#   #   environment = "dev"
#   #   team        = "mi-equipo"
#   # }
#   project_id      = var.sb_project_id
# }