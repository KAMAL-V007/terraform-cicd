# Project 6: Infrastructure as Code Pipeline (Terraform)

## 🌍 The Mission
You are responsible for the cloud infrastructure of a growing startup. We use **Terraform** to manage our AWS resources. Your goal is to create a safe, automated pipeline that validates, plans, and applies infrastructure changes.

## 📂 Project Structure
- `infra/`: Contains the Terraform code (`.tf` files).
- `policies/`: Contains OPA (Open Policy Agent) rules for compliance checking.

## 🏗 The Challenge Requirements

### 1. Code Quality & Formatting
- **Objective:** Keep the infrastructure code clean.
- **Task:** Create a workflow step that runs `terraform fmt -check` to ensure code follows the standard style. Fail the build if it's not formatted.

### 2. Static Analysis & Security Scanning
- **Objective:** Catch errors and security risks before they hit the cloud.
- **Task:**
    - Run `tflint` (Terraform Linter) to catch potential errors.
    - Run `tfsec` or `checkov` to scan for security vulnerabilities (e.g., public S3 buckets).
    - **Fail** the pipeline if critical issues are found.

### 3. Automated Planning (Pull Requests)
- **Objective:** See what will change before merging.
- **Task:** On a Pull Request to `main`:
    - Initialize Terraform (`terraform init`).
    - Run `terraform plan` and output the results.
    - **Bonus:** Post the `plan` output as a **Comment** on the Pull Request (using a GitHub Action bot).

### 4. Policy Compliance (OPA/Conftest)
- **Objective:** Enforce company rules (e.g., "All tags must include 'Environment'").
- **Task:** Use **Conftest** or **OPA** to check the terraform plan JSON against the rules in `policies/`.

### 5. Apply on Merge (CD)
- **Objective:** Deploy changes automatically.
- **Task:** On a push to the `main` branch:
    - Run `terraform apply -auto-approve`.
    - *Note:* You will need to handle AWS credentials using GitHub Secrets (`AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`). For this exercise, you can use `local` state or mock the credentials if you don't want to deploy real resources.

---

## 🛠 Recommended Tools
- `hashicorp/setup-terraform` action.
- `aquasecurity/tfsec-action` or `bridgecrewio/checkov-action`.
- `open-policy-agent/conftest`.

## ⚠️ Note on State
In a real world scenario, you would use a remote backend (like S3 + DynamoDB). For this exercise, strictly focusing on the **pipeline steps** is enough, but you can configure a backend if you wish.
