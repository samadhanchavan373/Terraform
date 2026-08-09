resource "time_sleep" "wait_for_nginx_ready" {
  create_duration = "180s"
  depends_on      = [azurerm_linux_virtual_machine.linuxvm]
}


resource "null_resource" "copyfiles" {
  count = var.virtual_machine_count
  provisioner "file" {
    content     = "<h1>This is web vm ${azurerm_linux_virtual_machine.linuxvm[count.index].computer_name}</h1>"
    destination = "/home/linuxadmin/Default.html"

    connection {
      type     = "ssh"
      user     = "linuxadmin"
      password = "testTEST@1234"
      host     = var.virtual_machines_ip_addresses[count.index]
    }

  }
  provisioner "remote-exec" {
    inline = ["sudo mv /home/linuxadmin/Default.html /var/www/html/Default.html"]

    connection {
      type     = "ssh"
      user     = "linuxadmin"
      password = "testTEST@1234"
      host     = var.virtual_machines_ip_addresses[count.index]
    }
  }

  depends_on = [time_sleep.wait_for_nginx_ready]
}
