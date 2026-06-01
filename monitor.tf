resource "azurerm_monitor_action_group" "cpu_usage" {
  name                = "example-actiongroup1"
  resource_group_name = azurerm_resource_group.rg.name
  short_name          = "cpu_usage"

  email_receiver {
    name = "sendtoadmin"
    email_address = "vipinnonia416@gmail.com"
  }
}

resource "azurerm_monitor_metric_alert" "cpu_example" {
  name                = "example-metricalert1"
  resource_group_name = azurerm_resource_group.rg.name
  scopes              = [azurerm_linux_virtual_machine.vm.id]
  description         = "Action will be triggered when cpu usage goes above 60% for 5 min(default)"

  criteria {
    metric_namespace = "Microsoft.Compute/virtualMachines"
    metric_name      = "Percentage CPU"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 60
  }

  action {
    action_group_id = azurerm_monitor_action_group.cpu_usage.id
  }
}


resource "azurerm_monitor_action_group" "disk_usage" {
  name                = "example-actiongroup2"
  resource_group_name = azurerm_resource_group.rg.name
  short_name          = "disk_usage"

  email_receiver {
    name = "sendtoadmin"
    email_address = "vipinnonia416@gmail.com"
  }
}

resource "azurerm_monitor_metric_alert" "disk_example" {
  name                = "example-metricalert2"
  resource_group_name = azurerm_resource_group.rg.name
  scopes              = [azurerm_linux_virtual_machine.vm.id]
  description         = "Action will be triggered when disk usage goes above 80% for 5 min(default)"

  criteria {
    metric_namespace = "Microsoft.Compute/virtualMachines"
    metric_name      = "Available Memory Bytes"
    aggregation      = "Average"
    operator         = "LessThan"
    threshold        = 20
  }

  action {
    action_group_id = azurerm_monitor_action_group.disk_usage.id
  }
}