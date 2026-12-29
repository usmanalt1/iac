variable "user_name" {
  type        = string
  description = "Name of the Terraform service account user to create (e.g. TERRAFORM_SVC)"
}

variable "rsa_public_key" {
  type        = string
  sensitive   = true
  description = "RSA public key (PEM, without header/footer) for key-pair authentication"
}
