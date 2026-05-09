Terraform Azure Infrastructure Deployment using Azure DevOps YAML CI/CD
Overview
This document explains how to:
•	Configure Terraform backend in Azure
•	Create and configure Service Principal (SPN)
•	Assign IAM roles
•	Create Azure DevOps Service Connection
•	Configure Terraform backend
•	Create Azure DevOps YAML pipeline
•	Resolve common backend authorization issues
This setup is useful for:
•	Terraform state management
•	Infrastructure deployment automation
•	Azure DevOps CI/CD implementation
•	Interview preparation
________________________________________
Architecture Flow
Developer Push -> Azure DevOps Pipeline -> Terraform Init -> Terraform Plan -> Terraform Apply -> Azure Resources
Terraform State File -> Stored in Azure Storage Account Backend
________________________________________
Recommended Naming Convention
Component	Name
Resource Group	rg-tf-backend-dev
Storage Account	sttfbackenddev001
Storage Container	tfstate
App Registration / SPN	terraform-sp
Service Connection	sc-terraform-dev
Pipeline File	terraform-infra-deploy.yml
________________________________________
Step 1: Create Storage Account for Terraform Backend
Purpose
Terraform state file (.tfstate) must be stored securely in Azure backend.
Create Resource Group
Example:
rg-tf-backend-dev
Create Storage Account
Example:
sttfbackenddev001
Recommended:
•	Performance: Standard
•	Replication: LRS
•	Enable secure transfer
________________________________________
Step 2: Create Storage Container
Inside Storage Account:
1.	Open Storage Account
2.	Go to Containers
3.	Create container
Container Name:
tfstate
Access level:
Private
________________________________________
Step 3: Create Service Principal (App Registration)
Purpose
Terraform and Azure DevOps use Service Principal to authenticate with Azure.
Create App Registration
Suggested Name:
terraform-sp
________________________________________
Step 4: Collect Required Values
After App Registration creation, collect:
Variable	Description
ARM_CLIENT_ID	Application (client) ID
ARM_TENANT_ID	Directory (tenant) ID
ARM_CLIENT_SECRET	Client secret value
ARM_SUBSCRIPTION_ID	Azure subscription ID
________________________________________
Step 5: Create Client Secret
1.	Open App Registration
2.	Certificates & Secrets
3.	New Client Secret
4.	Copy Secret Value immediately
Important:
Do not copy Secret ID. Copy Secret VALUE.
________________________________________
Step 6: Assign IAM Roles
A. Storage Account Permission
Open:
Storage Account -> Access Control (IAM)
Assign Role:
Storage Blob Data Contributor
Assign to:
terraform-sp
Purpose:
Allows Terraform to read/write state file in backend.
________________________________________
B. Subscription Permission
Open:
Subscription -> Access Control (IAM)
Assign Role:
Contributor
Assign to:
terraform-sp
Purpose:
Allows Terraform to create Azure resources.
________________________________________
Step 7: Create Azure DevOps Service Connection
Purpose
Azure DevOps pipeline authenticates to Azure using Service Connection.
Steps
1.	Azure DevOps
2.	Project Settings
3.	Service Connections
4.	New Service Connection
5.	Select:
Azure Resource Manager
6.	Authentication Method:
Service Principal (manual)
________________________________________
Service Connection Name
sc-terraform-dev
________________________________________
Enter Values
Field	Value
Subscription ID	ARM_SUBSCRIPTION_ID
Subscription Name	Your Subscription
Service Principal ID	ARM_CLIENT_ID
Service Principal Key	ARM_CLIENT_SECRET
Tenant ID	ARM_TENANT_ID
________________________________________
Step 8: Terraform Backend Configuration
Create:
backend.tf
Add:
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tf-backend-dev"
    storage_account_name = "sttfbackenddev001"
    container_name       = "tfstate"
    key                  = "dev.terraform.tfstate"
  }
}
________________________________________
Step 9: Terraform Folder Structure
Recommended Structure:
terraform/
 ├── main.tf
 ├── variables.tf
 ├── outputs.tf
 ├── backend.tf
 ├── provider.tf
 ├── dev.tfvars
 └── terraform-infra-deploy.yml
________________________________________
Step 10: Provider Configuration
Create:
provider.tf
Add:
provider "azurerm" {
  features {}
}
________________________________________
Step 11: Example Resource
Create:
main.tf
Example:
resource "azurerm_resource_group" "rg" {
  name     = "rg-demo-dev"
  location = "Central India"
}
________________________________________
Step 12: Azure DevOps YAML Pipeline
Create:
terraform-infra-deploy.yml
Example Pipeline:
trigger:
- main

pool:
  vmImage: ubuntu-latest

variables:
  serviceConnection: 'sc-terraform-dev'

stages:
- stage: Terraform
  jobs:
  - job: Deploy
    steps:

    - checkout: self

    - task: AzureCLI@2
      inputs:
        azureSubscription: $(serviceConnection)
        scriptType: bash
        scriptLocation: inlineScript
        inlineScript: |
          terraform init
          terraform validate
          terraform plan -out=tfplan
          terraform apply -auto-approve tfplan
________________________________________
Step 13: Common Terraform Commands
Initialize Backend
terraform init
Validate Configuration
terraform validate
Check Execution Plan
terraform plan
Apply Infrastructure
terraform apply
Destroy Infrastructure
terraform destroy
________________________________________
Step 14: Common Errors and Fixes
Error: 403 AuthorizationFailed
Example:
403 Forbidden
AuthorizationFailed
Reason
Service Principal does not have permission on Storage Account.
Fix
Assign:
Storage Blob Data Contributor
Role to:
terraform-sp
________________________________________
Error: Container Not Found
Reason
Terraform backend container not created.
Fix
Create:
tfstate
Container in Storage Account.
________________________________________
Error: Backend Initialization Failed
Reasons
•	Wrong storage account name
•	Wrong container name
•	Wrong resource group
•	Incorrect IAM permission
________________________________________
Step 15: Best Practices
Recommended
•	Use remote backend
•	Use separate tfstate per environment
•	Use naming standards
•	Store secrets securely
•	Use separate environments
•	Enable pipeline approvals for production
________________________________________
Step 16: Multi Environment Example
Example:
backend-dev.tfstate
backend-test.tfstate
backend-prod.tfstate
________________________________________
Step 17: Interview Explanation
Example Answer:
“I implemented Terraform infrastructure deployment using Azure DevOps YAML pipelines. I configured Azure remote backend using Storage Account and container for tfstate management. I created Service Principal authentication, configured RBAC permissions, created Azure DevOps Service Connection, and automated terraform init, plan, and apply using YAML pipeline.”
________________________________________
Final Flow Summary
1.	Create Resource Group
2.	Create Storage Account
3.	Create tfstate Container
4.	Create App Registration / SPN
5.	Generate Client Secret
6.	Assign IAM Roles
7.	Create Azure DevOps Service Connection
8.	Configure Terraform Backend
9.	Create Terraform Code
10.	Create YAML Pipeline
11.	Run terraform init
12.	Run terraform plan
13.	Run terraform apply
________________________________________
Important Notes
•	IAM permission propagation may take 2-5 minutes.
•	First pipeline run may fail due to RBAC delay.
•	Second run usually succeeds.
•	Never hardcode secrets in Terraform files.
________________________________________
Useful Terraform Files Summary
File	Purpose
main.tf	Main infrastructure resources
variables.tf	Input variables
outputs.tf	Output values
provider.tf	Azure provider configuration
backend.tf	Remote backend configuration
dev.tfvars	Environment variable values
________________________________________
End of Document
