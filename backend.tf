terraform {
  backend "gcs" {
    bucket = "seu-bucket-de-estado-terraform" # Substitua pelo nome do seu bucket do GCS
    prefix = "terraform/state"
  }
}
