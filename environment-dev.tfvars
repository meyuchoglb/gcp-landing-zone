# backend config
bucket              = "bucket-a-utilizar"
prefix              = "tfstates/project/dev"

# Defaults
project_id          = "proyecto-1"
default_region      = "us-central1"

# VPCs
vpc_name                     = "vpc-desarrollo"
subnet_name          = "subnet-desarrollo"
ip_range             = "192.168.130.0/24"
secondary_ip_ranges  = [
  {
    range_name    = "pods-range"
    ip_cidr_range = "172.19.0.0/16"
  },
  {
    range_name    = "service-range"
    ip_cidr_range = "10.1.0.0/23"
  }
]

# GKE
gke_cluster_name    = "mchat-cluster-dev"


