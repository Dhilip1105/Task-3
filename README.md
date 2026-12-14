# Task 3 – Infrastructure as Code (IaC) with Terraform

**DevOps Internship – Elevate Labs**

**Intern:** Dhilip C

## Objective

Provision, manage and destroy local Docker infrastructure using Terraform and understand the Infrastructure as Code lifecycle.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Terraform | Infrastructure provisioning and management |
| Docker | Containerization |
| Nginx | Web server |
| HCL | Infrastructure configuration |
| Git & GitHub | Version control |
| VS Code | Development environment |
| PowerShell | Command execution |

## Implementation

A sample task management application named **TaskFlow** was used to demonstrate infrastructure provisioning using Terraform.

Terraform manages the Docker image, container, port mapping and application file deployment.

## Architecture

```mermaid
flowchart TD
    A[Terraform Configuration] --> B[Docker Provider]
    B --> C[Docker Image - Nginx]
    C --> D[Docker Container]
    D --> E[TaskFlow Application]
    E --> F[localhost:3002]
```

## Infrastructure Configuration

| Resource | Configuration |
|---|---|
| Terraform Provider | kreuzwerker/docker |
| Docker Image | nginx:alpine |
| Container Name | terraform-nginx |
| Host Port | 3002 |
| Container Port | 80 |
| Application URL | http://localhost:3002 |

## Project Structure

```text
Task-3/
├── website/
│   └── index.html
├── logs/
├── screenshots/
├── main.tf
├── variables.tf
├── outputs.tf
├── .terraform.lock.hcl
├── .gitignore
└── README.md
```

## Execution Steps

### 1. Initialize Terraform

```powershell
terraform init
```

Downloads and initializes the required Docker provider.

### 2. Format and Validate

```powershell
terraform fmt
terraform validate
```

Formats and validates the infrastructure configuration.

### 3. Preview Infrastructure

```powershell
terraform plan
```

Previews the resources that Terraform will create.

### 4. Provision Infrastructure

```powershell
terraform apply
```

Creates the Docker image and container.

### 5. Verify Infrastructure

```powershell
docker ps --filter name=terraform-nginx
terraform state list
terraform output
```

Verifies the running container, managed resources and output values.

### 6. Verify Idempotency

```powershell
terraform plan
```

Expected result:

```text
No changes. Your infrastructure matches the configuration.
```

This demonstrates infrastructure consistency without unnecessary resource creation.

### 7. Destroy Infrastructure

```powershell
terraform destroy
```

Removes the resources managed by Terraform.

## Sample Application

TaskFlow is a lightweight task management application deployed using Terraform.

Features:

- Create, edit and delete tasks.
- Task priorities and due dates.
- Task completion tracking.
- Search and filtering.
- Browser local storage.
- Responsive dashboard.

The application serves as a demonstration of provisioned infrastructure.

## Screenshots

### 1. Terraform Initialization

![Terraform Init](screenshots/terraform-init.png)

### 2. Configuration Validation

![Terraform Validate](screenshots/terraform-validate.png)

### 3. Infrastructure Plan

![Terraform Plan](screenshots/terraform-plan.png)

### 4. Infrastructure Provisioning

![Terraform Apply](screenshots/terraform-apply.png)


### 5. Idempotency Verification

![No Changes](screenshots/terraform-no-changes.png)

### 6. Infrastructure Destruction

![Terraform Destroy](screenshots/terraform-destroy.png)

### 7. Infrastructure Removal Verification

![Infrastructure Removal](screenshots/infrastructure-removal.png)

## Challenges Faced

### PowerShell Command-Line Argument Error

Encountered a command-line argument parsing error while saving the Terraform execution plan.

Resolved by enclosing the output argument in double quotes:

```powershell
terraform plan "-out=task3.tfplan"
```

### Duplicate Application Code

Identified duplicate JavaScript declarations in the application file and resolved them by replacing the existing HTML with a single complete version.

### Port Conflict Prevention

Selected port 3002 to avoid conflicts with applications developed during previous internship tasks.

## Security Practices

- Excluded Terraform state files from GitHub.
- Excluded saved Terraform execution plans.
- Excluded downloaded provider binaries.
- Restricted application access to localhost.
- Retained the provider dependency lock file for reproducibility.

## Key Learnings

- Infrastructure as Code fundamentals.
- Terraform providers and resources.
- Declarative infrastructure configuration.
- Infrastructure provisioning and destruction.
- Terraform state management.
- Resource dependencies.
- Input variables and output values.
- Infrastructure idempotency.
- Docker infrastructure automation.

## Previous Internship Tasks

| Task | Technology | Focus |
|---|---|---|
| Task 1 | GitHub Actions | CI/CD automation |
| Task 2 | Jenkins | Automated build, test and deployment |
| Task 3 | Terraform | Infrastructure as Code |

## Conclusion

This task demonstrates the Terraform infrastructure lifecycle, from initialization and planning to provisioning, verification and destruction of local Docker resources.

## Author

**Dhilip C**

DevOps Intern – Elevate Labs

GitHub: https://github.com/Dhilip1105