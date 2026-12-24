# Without this file, the rename destroys the old resource and creates a new one.
moved {
  from = terraform_data.orders_db
  to   = terraform_data.orders_primary
}
