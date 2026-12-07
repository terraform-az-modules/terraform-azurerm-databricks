provider "azurerm" {
  features {}
  subscription_id = "000000-11111-1223-XXX-XXXXXXXXXXXX"
}

##-----------------------------------------------------------------------------
## Databricks module call.
## Placeholder IDs: replace with your own resource group, virtual network, subnets and NSG associations.
##-----------------------------------------------------------------------------
module "databricks" {
  source                                               = "../../"
  name                                                 = "core"
  environment                                          = "dev"
  resource_group_name                                  = "rg-core-dev"
  location                                             = "centralindia"
  virtual_network_id                                   = "/subscriptions/000000-11111-1223-XXX-XXXXXXXXXXXX/resourceGroups/rg-core-dev/providers/Microsoft.Network/virtualNetworks/vnet-core-dev"
  public_subnet_name                                   = "pub-subnet"
  private_subnet_name                                  = "pvt-subnet"
  public_subnet_network_security_group_association_id  = "/subscriptions/000000-11111-1223-XXX-XXXXXXXXXXXX/resourceGroups/rg-core-dev/providers/Microsoft.Network/virtualNetworks/vnet-core-dev/subnets/pub-subnet"
  private_subnet_network_security_group_association_id = "/subscriptions/000000-11111-1223-XXX-XXXXXXXXXXXX/resourceGroups/rg-core-dev/providers/Microsoft.Network/virtualNetworks/vnet-core-dev/subnets/pvt-subnet"
}
