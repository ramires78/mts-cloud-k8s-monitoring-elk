resource "mws_iam_service_account" "k8s_nodes" {
  service_account = "k8s-nodes"
}

# Даем нодам права чтоб качали образы с МТС
resource "mws_resmanager_project_role_binding" "k8s_nodes_registry" {
  role_binding = "k8s-nodes-registry-puller"
  role         = "iam/roles/registry.puller"

  subject = {
    service_account = mws_iam_service_account.k8s_nodes.id
  }
}
