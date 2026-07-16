# Inputs — change these here or override with -var / terraform.tfvars.

variable "region" {
  description = "AWS region (Stockholm = eu-north-1)"
  type        = string
  default     = "eu-north-1"
}

variable "instance_type" {
  description = "Instance size. eu-north-1 free tier = t3.micro (t2.micro is NOT available here)."
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Name of the SSH key pair created in AWS"
  type        = string
  default     = "cloud1-tf"
}

variable "public_key_path" {
  description = "Local path to the PUBLIC key uploaded to AWS"
  type        = string
  default     = "~/.ssh/cloud1-tf.pub"
}

variable "ssh_cidr" {
  description = "Who may SSH (port 22)"
  type        = string
  default     = "0.0.0.0/0" #change this later TODO
}

variable "instance_count" {
  description = "How many identical servers (1 = single, 2 = parallel deploy). Set via -var-file."
  type        = number
  default     = 1
}
