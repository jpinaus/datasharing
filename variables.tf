# OCI Authentication Variables
variable "tenancy_ocid" {
  description = "The OCID of your tenancy"
  type        = string
}

variable "user_ocid" {
  description = "The OCID of the user calling the API"
  type        = string
}

variable "fingerprint" {
  description = "Fingerprint for the key pair being used"
  type        = string
}

variable "private_key_path" {
  description = "The path to the private key used for authentication"
  type        = string
}

variable "region" {
  description = "The OCI region where resources will be created"
  type        = string
  default     = "uk-london-1"
}

# Compartment Variables
variable "compartment_ocid" {
  description = "The OCID of the compartment where resources will be created"
  type        = string
}

# VCN Variables
variable "vcn_display_name" {
  description = "Display name for the VCN"
  type        = string
  default     = "london-vcn"
}

variable "vcn_dns_label" {
  description = "DNS label for the VCN"
  type        = string
  default     = "londonvcn"
}

variable "vcn_cidr_block" {
  description = "CIDR block for the VCN"
  type        = string
  default     = "10.0.0.0/16"
}

# Public Subnet Variables
variable "public_subnet_name" {
  description = "Display name for the public subnet"
  type        = string
  default     = "public-subnet"
}

variable "public_subnet_dns_label" {
  description = "DNS label for the public subnet"
  type        = string
  default     = "public"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

# Private Subnet Variables
variable "private_subnet_name" {
  description = "Display name for the private subnet"
  type        = string
  default     = "private-subnet"
}

variable "private_subnet_dns_label" {
  description = "DNS label for the private subnet"
  type        = string
  default     = "private"
}

variable "private_subnet_cidr" {
  description = "CIDR block for the private subnet"
  type        = string
  default     = "10.0.2.0/24"
}
