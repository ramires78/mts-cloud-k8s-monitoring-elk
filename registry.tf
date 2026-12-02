resource "terraform_data" "registry" {

  # Сначала готовим хранилище в МТС
  provisioner "local-exec" {
    command = "/bin/bash ${path.module}/scripts/prepare-registry.sh"
  }

  # Теперь качаю образы и заливаю их в МТС
  provisioner "local-exec" {
    command = "/bin/bash ${path.module}/scripts/upload-images.sh"
  }

  # Удаляю хранилище образов при уничтожении стенда
  provisioner "local-exec" {
    when    = destroy
    command = "/bin/bash ./scripts/delete-registry.sh"
  }
}
