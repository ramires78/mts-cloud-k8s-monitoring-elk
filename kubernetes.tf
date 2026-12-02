resource "mws_mk8s_cluster" "k8s" {
  cluster_name = "k8s"

  availability = {
    standalone = {
      zone = "ru-central1-a"
    }
  }

  network = {
    pods_cidr     = "10.20.0.0/18"
    services_cidr = "10.21.0.0/18"

    primary_endpoint = {
      spec = {
        subnet = mws_vpc_subnet.k8s.id
      }
    }

    public_endpoint = {
      spec = {}
    }
  }

  # Врубаем сеть чтоб поды между собой общались
  plugins = {
    cni = {
      calico = "{}"
    }
  }

  version_control = {
    release_channel = "stable"
  }
}
