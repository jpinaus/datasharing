# Virtual Cloud Network
resource "oci_core_vcn" "main_vcn" {
  compartment_id = var.compartment_ocid
  display_name   = var.vcn_display_name
  dns_label      = var.vcn_dns_label
  cidr_blocks    = [var.vcn_cidr_block]
}

# Internet Gateway
resource "oci_core_internet_gateway" "main_ig" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.main_vcn.id
  display_name   = "${var.vcn_display_name}-internet-gateway"
  enabled        = true
}

# Route Table for Public Subnet
resource "oci_core_route_table" "public_route_table" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.main_vcn.id
  display_name   = "${var.vcn_display_name}-public-route-table"

  route_rules {
    network_entity_id = oci_core_internet_gateway.main_ig.id
    destination       = "0.0.0.0/0"
    destination_type  = "CIDR_BLOCK"
  }
}

# Route Table for Private Subnet
resource "oci_core_route_table" "private_route_table" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.main_vcn.id
  display_name   = "${var.vcn_display_name}-private-route-table"
}

# Security List for Public Subnet
resource "oci_core_security_list" "public_security_list" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.main_vcn.id
  display_name   = "${var.vcn_display_name}-public-security-list"

  # Egress Rules - Allow all outbound traffic
  egress_security_rules {
    destination = "0.0.0.0/0"
    protocol    = "all"
    stateless   = false
  }

  # Ingress Rules - Allow SSH
  ingress_security_rules {
    protocol    = "6" # TCP
    source      = "0.0.0.0/0"
    stateless   = false
    description = "Allow SSH"

    tcp_options {
      min = 22
      max = 22
    }
  }

  # Ingress Rules - Allow HTTP
  ingress_security_rules {
    protocol    = "6" # TCP
    source      = "0.0.0.0/0"
    stateless   = false
    description = "Allow HTTP"

    tcp_options {
      min = 80
      max = 80
    }
  }

  # Ingress Rules - Allow HTTPS
  ingress_security_rules {
    protocol    = "6" # TCP
    source      = "0.0.0.0/0"
    stateless   = false
    description = "Allow HTTPS"

    tcp_options {
      min = 443
      max = 443
    }
  }

  # Ingress Rules - Allow ICMP for ping
  ingress_security_rules {
    protocol    = "1" # ICMP
    source      = "0.0.0.0/0"
    stateless   = false
    description = "Allow ICMP ping"
  }
}

# Security List for Private Subnet
resource "oci_core_security_list" "private_security_list" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.main_vcn.id
  display_name   = "${var.vcn_display_name}-private-security-list"

  # Egress Rules - Allow all outbound traffic
  egress_security_rules {
    destination = "0.0.0.0/0"
    protocol    = "all"
    stateless   = false
  }

  # Ingress Rules - Allow all traffic from VCN
  ingress_security_rules {
    protocol    = "all"
    source      = var.vcn_cidr_block
    stateless   = false
    description = "Allow all traffic from VCN"
  }
}

# Public Subnet
resource "oci_core_subnet" "public_subnet" {
  compartment_id             = var.compartment_ocid
  vcn_id                     = oci_core_vcn.main_vcn.id
  cidr_block                 = var.public_subnet_cidr
  display_name               = var.public_subnet_name
  dns_label                  = var.public_subnet_dns_label
  route_table_id             = oci_core_route_table.public_route_table.id
  security_list_ids          = [oci_core_security_list.public_security_list.id]
  prohibit_public_ip_on_vnic = false
  prohibit_internet_ingress  = false
}

# Private Subnet
resource "oci_core_subnet" "private_subnet" {
  compartment_id             = var.compartment_ocid
  vcn_id                     = oci_core_vcn.main_vcn.id
  cidr_block                 = var.private_subnet_cidr
  display_name               = var.private_subnet_name
  dns_label                  = var.private_subnet_dns_label
  route_table_id             = oci_core_route_table.private_route_table.id
  security_list_ids          = [oci_core_security_list.private_security_list.id]
  prohibit_public_ip_on_vnic = true
  prohibit_internet_ingress  = true
}
