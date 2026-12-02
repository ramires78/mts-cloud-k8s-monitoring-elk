resource "mws_mk8s_node_group" "app" {
  depends_on      = [mws_resmanager_project_role_binding.k8s_nodes_registry]
  cluster_name    = mws_mk8s_cluster.k8s.cluster_name
  node_group_name = "application"

  service_account = {
    ref = mws_iam_service_account.k8s_nodes.id
  }

  subnet = {
    ref = mws_vpc_subnet.k8s.metadata.id
  }

  vm_type = {
    ref = "compute/vmTypes/base-2-4"
  }

  scale = {
    fixed = 1
  }

  rollout_strategy = {
    max_surge       = 1
    max_unavailable = 0
  }

  version_control = {
    auto_update = true
  }

  image_storage_size = "20Gb"
  zone               = "ru-central1-a"
}

# Эта нода будет под Прометеус и Графану
resource "mws_mk8s_node_group" "monitoring" {
  depends_on      = [mws_resmanager_project_role_binding.k8s_nodes_registry]
  cluster_name    = mws_mk8s_cluster.k8s.cluster_name
  node_group_name = "monitoring"

  service_account = {
    ref = mws_iam_service_account.k8s_nodes.id
  }

  subnet = {
    ref = mws_vpc_subnet.k8s.metadata.id
  }

  vm_type = {
    ref = "compute/vmTypes/base-2-8"
  }

  scale = {
    fixed = 1
  }

  rollout_strategy = {
    max_surge       = 1
    max_unavailable = 0
  }

  version_control = {
    auto_update = true
  }

  image_storage_size = "20Gb"
  zone               = "ru-central1-a"
}

# Тут будет Эластик Логсташ и Кибана
resource "mws_mk8s_node_group" "logging" {
  depends_on      = [mws_resmanager_project_role_binding.k8s_nodes_registry]
  cluster_name    = mws_mk8s_cluster.k8s.cluster_name
  node_group_name = "logging"

  service_account = {
    ref = mws_iam_service_account.k8s_nodes.id
  }

  subnet = {
    ref = mws_vpc_subnet.k8s.metadata.id
  }

  vm_type = {
    ref = "compute/vmTypes/base-2-16"
  }

  scale = {
    fixed = 1
  }

  rollout_strategy = {
    max_surge       = 1
    max_unavailable = 0
  }

  version_control = {
    auto_update = true
  }

  image_storage_size = "40Gb"
  zone               = "ru-central1-a"
}
