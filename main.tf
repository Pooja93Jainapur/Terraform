module "rg" {
  source = "./modules/resourcegroup"
  rg_name = var.rg_name
  location = var.location
}

module "rg_new" {
  source = "./modules/resourcegroup"
  rg_name = var.rg_name_2
  location = var.location
}

// module "storage" {
//   source = "./modules/storageaccount"
//   sa_name = "mystorageaccount"
//   rg_name = module.rg.rg_name
//   location = module.rg.location
// }

module "appservice" {
  source = "./modules/appservice"
  depends_on = [module.rg] # it wait till RG created 100%
  rg_name = var.rg_name
  location = var.location
  plan_name = var.plan_name
  app_name = var.app_name
 }

#for loop
 module "rg_loop" {
  source   = "./modules/resourcegroup"
  # This is the loop!
  for_each = toset(var.rg_names)
  # "each.value" refers to the current name in the list (e.g., "rg-dev")
  rg_name  = each.value 
  location = "East US"
}

#count
module "rg_count_test" {
  source   = "./modules/resourcegroup"
   # This tells Terraform: "Run this block 3 times"
  count    = var.rg_count 
  # count.index starts at 0, then 1, then 2
  rg_name  = "rg-experiment-${count.index}" 
  location = "East US"
}

# 1. Create the Key Vault
module "keyvault" {
  source   = "./modules/keyvault"
  kv_name  = var.keyvault_name
  kv_sku   = var.kv_sku
  rg_name  = module.rg.rg_name 
  location = var.location 
}

// # 2. Create the SQL Server
// module "sql" {
//   source          = "./modules/sql"
//   sql_server_name = var.sql_server_name 
//   sql_db_name     = var.sql_db_name 
//   sql_sku         = var.sql_sku 
//   rg_name         = module.rg.rg_name
//   location        = var.location 
//   sql_password    = var.sql_admin_password 
// }