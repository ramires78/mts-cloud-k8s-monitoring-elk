# Берем внешний IP чтоб кубер мог ходить в инет
resource "mws_vpc_external_address" "k8s_nat_ip" {
  external_address = "k8s-nat-ip"
}

# Поднимаем NAT без него ноды в инет не выйдут
resource "mws_vpc_egress_nat" "k8s" {
  egress_nat = "k8s-nat"
  network    = mws_vpc_network.k8s.network

  external = {
    addresses = [
      {
        ref = mws_vpc_external_address.k8s_nat_ip.metadata.id
      }
    ]
  }

  internal = {
    subnets = [mws_vpc_subnet.k8s.metadata.id]
  }
}
