output "virtual_machine_ids" {
  value = { for machine in azurerm_windows_virtual_machine.webvms : machine.name => {
    virtual_machine_id = machine.id
    principal_id       = machine.identity[0].principal_id
  } }
}