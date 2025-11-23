# Oracle Cloud Infrastructure VCN with Subnets - Terraform Configuration

This Terraform configuration creates a Virtual Cloud Network (VCN) with 2 subnets in Oracle Cloud Infrastructure, located in the London, UK region.

## Architecture Overview

This configuration creates the following resources:

- **1 VCN (Virtual Cloud Network)** - Main network with CIDR block `10.0.0.0/16`
- **2 Subnets**:
  - **Public Subnet** (`10.0.1.0/24`) - Accessible from the internet
  - **Private Subnet** (`10.0.2.0/24`) - Isolated from the internet
- **1 Internet Gateway** - Enables internet access for the public subnet
- **2 Route Tables** - One for public subnet (with internet access) and one for private subnet
- **2 Security Lists** - Security rules for public and private subnets

## Prerequisites

1. **Oracle Cloud Infrastructure Account** - You need an active OCI account
2. **Terraform** - Install Terraform (version 1.0 or higher)
   ```bash
   # Download from https://www.terraform.io/downloads.html
   # Or use package manager:
   brew install terraform  # macOS
   ```

3. **OCI CLI Configuration** - Set up your OCI API credentials:
   - Create an API key pair in OCI Console
   - Note your tenancy OCID, user OCID, and fingerprint
   - Save the private key to `~/.oci/oci_api_key.pem`

## Quick Start

### 1. Configure Your Credentials

Copy the example variables file and fill in your OCI credentials:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` with your actual values:

```hcl
tenancy_ocid     = "ocid1.tenancy.oc1..aaaaaaaa..."
user_ocid        = "ocid1.user.oc1..aaaaaaaa..."
fingerprint      = "xx:xx:xx:xx:xx:xx:xx:xx:xx:xx:xx:xx:xx:xx:xx:xx"
private_key_path = "~/.oci/oci_api_key.pem"
region           = "uk-london-1"
compartment_ocid = "ocid1.compartment.oc1..aaaaaaaa..."
```

### 2. Find Your Compartment OCID

You can find your compartment OCID in the OCI Console:
- Navigate to **Identity & Security** → **Compartments**
- Select your compartment
- Copy the OCID

Alternatively, use the OCI CLI:
```bash
oci iam compartment list --all
```

### 3. Initialize Terraform

```bash
terraform init
```

### 4. Preview the Changes

```bash
terraform plan
```

### 5. Deploy the Infrastructure

```bash
terraform apply
```

Type `yes` when prompted to confirm the deployment.

### 6. View Outputs

After deployment, Terraform will display important information:

```
Outputs:

vcn_id = "ocid1.vcn.oc1..."
public_subnet_id = "ocid1.subnet.oc1..."
private_subnet_id = "ocid1.subnet.oc1..."
```

## Configuration Details

### VCN Settings

- **Region**: `uk-london-1` (London, UK)
- **CIDR Block**: `10.0.0.0/16`
- **DNS Label**: `londonvcn`

### Public Subnet

- **CIDR Block**: `10.0.1.0/24`
- **Internet Access**: Yes
- **Public IP Assignment**: Allowed
- **Security Rules**:
  - Inbound: SSH (22), HTTP (80), HTTPS (443), ICMP
  - Outbound: All traffic

### Private Subnet

- **CIDR Block**: `10.0.2.0/24`
- **Internet Access**: No
- **Public IP Assignment**: Prohibited
- **Security Rules**:
  - Inbound: All traffic from VCN CIDR
  - Outbound: All traffic

## Customization

You can customize the configuration by modifying values in `terraform.tfvars`:

```hcl
# Change VCN name
vcn_display_name = "my-custom-vcn"

# Change CIDR blocks
vcn_cidr_block       = "172.16.0.0/16"
public_subnet_cidr   = "172.16.1.0/24"
private_subnet_cidr  = "172.16.2.0/24"

# Change subnet names
public_subnet_name  = "web-subnet"
private_subnet_name = "database-subnet"
```

## Managing the Infrastructure

### View Current State

```bash
terraform show
```

### Update Infrastructure

Make changes to `terraform.tfvars` or the `.tf` files, then:

```bash
terraform plan
terraform apply
```

### Destroy Infrastructure

To remove all created resources:

```bash
terraform destroy
```

**Warning**: This will permanently delete your VCN and all associated resources!

## Outputs

The configuration provides the following outputs:

| Output | Description |
|--------|-------------|
| `vcn_id` | OCID of the VCN |
| `vcn_name` | Display name of the VCN |
| `vcn_cidr_block` | CIDR block of the VCN |
| `public_subnet_id` | OCID of the public subnet |
| `public_subnet_cidr` | CIDR block of the public subnet |
| `private_subnet_id` | OCID of the private subnet |
| `private_subnet_cidr` | CIDR block of the private subnet |
| `internet_gateway_id` | OCID of the internet gateway |
| `public_route_table_id` | OCID of the public route table |
| `private_route_table_id` | OCID of the private route table |

## Files

- **`provider.tf`** - Terraform and OCI provider configuration
- **`main.tf`** - Main infrastructure resources (VCN, subnets, gateways, etc.)
- **`variables.tf`** - Variable declarations
- **`outputs.tf`** - Output declarations
- **`terraform.tfvars.example`** - Example configuration file
- **`terraform.tfvars`** - Your actual configuration (gitignored)

## Security Considerations

1. **Never commit `terraform.tfvars`** to version control - it contains sensitive credentials
2. **Protect your private key** - Keep `oci_api_key.pem` secure
3. **Review security list rules** - Adjust based on your security requirements
4. **Use principle of least privilege** - Only grant necessary permissions

## Troubleshooting

### Authentication Error

If you get authentication errors:
- Verify your OCIDs are correct
- Check that your private key path is correct
- Ensure your API key is active in OCI Console

### Region Not Available

If the London region is not available:
- Check your tenancy subscribed regions in OCI Console
- You can change the region in `terraform.tfvars`

### Quota Exceeded

If you hit resource quotas:
- Request quota increases in OCI Console
- Check Service Limits in Identity & Security

## Additional Resources

- [OCI Terraform Provider Documentation](https://registry.terraform.io/providers/oracle/oci/latest/docs)
- [OCI VCN Documentation](https://docs.oracle.com/en-us/iaas/Content/Network/Concepts/overview.htm)
- [Terraform Documentation](https://www.terraform.io/docs)

## Support

For issues with:
- **Terraform configuration**: Check the Terraform documentation
- **OCI resources**: Consult OCI documentation or support
- **Authentication**: Verify your OCI CLI configuration

## License

This configuration is provided as-is for educational and production use.
