# Разрешаю своему маку подключаться к куберу через интернет

resource "mws_vpc_firewall_rule" "k8s_api" {
  firewall_rule = "k8s-api"
  network       = mws_vpc_network.k8s.network

  priority  = 1000
  direction = "INGRESS"
  action    = "ALLOW"
  active    = true

  source = {
    spec = {
      cidrs = ["203.0.113.10/32"]
    }
  }

  destination = {
    spec = {
      cidrs = ["10.10.0.0/24"]
    }
  }

  proto_ports = ["TCP:6443"]
}
