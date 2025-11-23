# VCN Outputs
output "vcn_id" {
  description = "The OCID of the VCN"
  value       = oci_core_vcn.main_vcn.id
}

output "vcn_name" {
  description = "The display name of the VCN"
  value       = oci_core_vcn.main_vcn.display_name
}

output "vcn_cidr_block" {
  description = "The CIDR block of the VCN"
  value       = oci_core_vcn.main_vcn.cidr_blocks
}

# Internet Gateway Outputs
output "internet_gateway_id" {
  description = "The OCID of the Internet Gateway"
  value       = oci_core_internet_gateway.main_ig.id
}

# Public Subnet Outputs
output "public_subnet_id" {
  description = "The OCID of the public subnet"
  value       = oci_core_subnet.public_subnet.id
}

output "public_subnet_name" {
  description = "The display name of the public subnet"
  value       = oci_core_subnet.public_subnet.display_name
}

output "public_subnet_cidr" {
  description = "The CIDR block of the public subnet"
  value       = oci_core_subnet.public_subnet.cidr_block
}

# Private Subnet Outputs
output "private_subnet_id" {
  description = "The OCID of the private subnet"
  value       = oci_core_subnet.private_subnet.id
}

output "private_subnet_name" {
  description = "The display name of the private subnet"
  value       = oci_core_subnet.private_subnet.display_name
}

output "private_subnet_cidr" {
  description = "The CIDR block of the private subnet"
  value       = oci_core_subnet.private_subnet.cidr_block
}

# Route Table Outputs
output "public_route_table_id" {
  description = "The OCID of the public route table"
  value       = oci_core_route_table.public_route_table.id
}

output "private_route_table_id" {
  description = "The OCID of the private route table"
  value       = oci_core_route_table.private_route_table.id
}

# Security List Outputs
output "public_security_list_id" {
  description = "The OCID of the public security list"
  value       = oci_core_security_list.public_security_list.id
}

output "private_security_list_id" {
  description = "The OCID of the private security list"
  value       = oci_core_security_list.private_security_list.id
}
