# save state locally for now, will move to GCS once we have the project setup
terraform {
  backend "local" {
    path = "terraform.tfstate"
  }
}