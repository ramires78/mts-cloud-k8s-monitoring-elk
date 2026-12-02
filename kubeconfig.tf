resource "terraform_data" "kubeconfig" {

  # Если меняю плейбук или манифесты, заново запускаю Анзибл
  triggers_replace = {
    for f in fileset("${path.module}/ansible", "**") :
    f => filesha256("${path.module}/ansible/${f}")
  }


  depends_on = [
    terraform_data.registry,
    mws_vpc_firewall_rule.k8s_api,
    mws_mk8s_cluster.k8s,
    mws_mk8s_node_group.app,
    mws_mk8s_node_group.monitoring,
    mws_mk8s_node_group.logging
  ]

  # Ноды поднялись теперь цепляемся к куберу
  provisioner "local-exec" {
    command = "mws mk8s get-kubeconfig k8s --public-endpoint --kubeconfig ${path.module}/.kubeconfig --force --no-input"
  }

  # Дальше Анзибл сам все приложения поднимет
  provisioner "local-exec" {
    command = "ansible-playbook ${path.module}/ansible/site.yml"
  }

}
