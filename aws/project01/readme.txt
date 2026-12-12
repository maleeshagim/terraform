Project01 : AWS VPC with Terraform

Terraform code that creates a basic AWS network. The architecture
diagram is included in this repo.

Resources created
- 1 VPC: 10.0.0.0/16
- 1 Private subnet: 10.0.0.0/24
- 1 Private route table, associated with the private subnet

Region
us-east-1 (N. Virginia)

Prerequisites
- Terraform installed
- AWS CLI installed and configured

Usage
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply

To remove everything:
terraform destroy

Check Architecture diagram also included 

Thank you,
Maleesha Gimshan E.