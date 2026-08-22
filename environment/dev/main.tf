module "m_rg" {
  source = "../../child_module/rg"
  rgs    = var.rgs
}

module "m_vnet" {
  source = "../../child_module/vnet"
  vnets  = var.vnets
  depends_on = [ module.m_rg ]
}

module "m_subnet" {
  source  = "../../child_module/subnet"
  subnets = var.subnets
  depends_on = [ module.m_vnet ]
}

module "m_public_ip" {
  source = "../../child_module/public_ip"
  demo_PIPs = var.demo_PIPs
  depends_on = [ module.m_rg ]
}

module "m_nic" {
  source = "../../child_module/virtual_machine"
  vms = var.vms
 depends_on = [ module.m_subnet,module.m_public_ip ]
}