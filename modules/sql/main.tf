// resource "azurerm_mssql_server" "sql" {
//   name                         = var.sql_server_name
//   resource_group_name          = var.rg_name
//   location                     = var.location
//   version                      = "12.0"
//   administrator_login          = "sqladmin"
//   administrator_login_password = var.sql_password
// }

// resource "azurerm_mssql_database" "db" {
//   name           = "terraform-db"
//   server_id      = azurerm_mssql_server.sql.id
//   collation      = "SQL_Latin1_General_CP1_CI_AS"
//   license_type   = "BasePrice"
//   max_size_gb    = 2
//   sku_name       = var.sql_sku
// }