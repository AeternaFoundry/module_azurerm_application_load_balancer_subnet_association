resource "azurerm_application_load_balancer_subnet_association" "application_load_balancer_subnet_associations" {
  for_each = var.application_load_balancer_subnet_associations

  application_load_balancer_id = each.value.application_load_balancer_id
  name                         = each.value.name
  subnet_id                    = each.value.subnet_id
  tags                         = each.value.tags

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

