# Создаю свою сеть в мтс
resource "mws_vpc_network" "k8s" {
  # Даю сети название
  network = "k8s-network"
}

# Внутри сети создаю подсеть для виртуалок
resource "mws_vpc_subnet" "k8s" {
  subnet = "k8s-subnet"
  # Привязываю подсеть к сети которую создал выше
  network = mws_vpc_network.k8s.network
  cidr    = "10.10.0.0/24"
}
