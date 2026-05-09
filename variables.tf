variable "rg_name" {
    description = "Name of the Resource Group"
    type        = string
}
variable "location" {
    description = "Location of the Resource Group"
    type        = string
}

variable "app_name" {
    description = "Name of the App Service"
    type        = string
}
variable "plan_name" {
    description = "Name of the App Service Plan"
    type        = string
}
variable "rg_name_2" {
    description = "Name of the second Resource Group"
    type        = string
}
## for loop
variable "rg_names" {
  type    = list(string)
  default = ["rg-dev", "rg-test", "rg-prod"]
}
# count
variable "rg_count" {
  type    = number
  default = 2
}

## Key Vault Configuration
variable "keyvault_name" {
  description = "The globally unique name for the Azure Key Vault"
  type        = string
}

variable "kv_sku" {
  description = "sku_name for the Key Vault"
  type    = string
}

## SQL Server Configuration
// variable "sql_server_name" {
//   description = "The name of the Azure SQL Server"
//   type        = string
// }

// variable "sql_db_name" {
//   description = "The name of the SQL Database"
//   type        = string
// }

// ## SQL Performance (SKU)
// variable "sql_sku" {
//   description = "The performance tier for the SQL Database"
//   type        = string 
// }



// variable "sql_admin_password" { 
//   sensitive = true
//    }