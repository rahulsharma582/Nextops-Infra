# JD-Aligned Engineering Use Cases

This catalogue maps the Azure/DevOps role requirements shared during interview preparation to the repositories that contain relevant engineering examples. It distinguishes implemented repository evidence from capabilities that still require a successful run or live environment validation.

## Role-to-project mapping

| Role requirement | Relevant repositories | Demonstrable engineering scenario |
|---|---|---|
| Senior Azure DevOps Engineer | `3-tier-Archietecture-Kubernetes`, `Rahulinfrapipeline`, `Nextops-Infra`, `Github-pipeline` | Terraform validation, security scans, saved plan, review/approval gates, Azure deployment pipeline patterns and AKS platform foundations |
| Cloud Platform / SRE | `3-tier-Archietecture-Kubernetes`, `azure-platform`, `terraform-azure-infrastructure`, `azure-operations-finops-toolkit` | Modular platform infrastructure, network segmentation, workload platform, monitoring/Log Analytics, operational checks and cost governance |
| Azure VM / Infrastructure Operations (IGT-style) | `terraform-azure-infrastructure`, `Sanwaria--Terraform-Azure-LandingZone`, `azure-platform` | Hub/spoke networking, Linux VM, NSG, Bastion, Application Gateway, storage and managed PostgreSQL patterns |
| Cloud Operations Engineer | `azure-operations-finops-toolkit`, `terraform-azure-infrastructure` | Resource inventory/tag audit, Azure Monitor and Log Analytics query patterns, cost review, alert triage and infrastructure troubleshooting |
| DevSecOps / Secure Delivery | `devsecops-demo`, `devsecops-pipeline-framework`, `DevOps-Acuity-Lab`, `di-B18ADO-pipelines` | Pull-request validation, dependency/image scanning, SBOM, Checkov, TFLint, secret-safe pipeline design and controlled Terraform delivery |
| Identity / Secrets / Cyber D&R | `NextOps-TeamCity-3Tier`, `3-tier-Archietecture-Kubernetes`, `Nextops-Infra` | OIDC/workload identity, managed identities, Key Vault, scoped RBAC and private service connectivity; validate each identity assignment before production use |
| Application / Platform Delivery | `NextOps-TeamCity-3Tier`, `axion-ingestion-service`, `NextOps-frontend-repository`, `Docker-compose-yaml-project` | React/NGINX presentation tier, FastAPI/Node service tier, PostgreSQL data tier, container builds, health/readiness checks and deployment promotion patterns |

## Implemented evidence vs. validation gates

- **Docker Compose three-tier examples:** `Docker-compose-yaml-project` and `axion-ingestion-service` now contain frontend, backend and PostgreSQL services, deployment configuration and GitHub Actions validation/build workflows. The latest Axion three-tier CI run completed successfully.
- **TeamCity + Octopus platform:** `NextOps-TeamCity-3Tier` contains application, Compose, Kubernetes, Terraform environment roots, TeamCity Kotlin DSL and Octopus deployment scripts. GitHub validation is being used to expose and correct root-configuration defects; this is not proof of a live Octopus deployment.
- **AKS infrastructure:** `3-tier-Archietecture-Kubernetes` contains Terraform foundations and security/cost pipeline stages. Do not describe an AKS workload deployment as completed until a deployment stage and successful rollout evidence exist.
- **Terraform foundations:** `-azure-terraform-foundation`, `DevOps-Acuity-Lab`, `Github-pipeline`, `terraform15Aug`, `azure-platform` and `terraform-azure-infrastructure` focus on reusable infrastructure patterns and CI validation. A green validation workflow does not create Azure resources.
- **Frontend console:** `NextOps-frontend-repository` is a frontend application; its backend and data services remain separate integrations. Its CI build and Docker image build must pass before claiming the container is verified.

## Interview storytelling template

For each scenario, explain:

1. **Context:** environment, service criticality, constraints and ownership.
2. **Design:** network boundaries, identity, infrastructure modules and application tiers.
3. **Delivery:** PR validation, format/lint/security scans, plan artifact and approval.
4. **Operations:** health/readiness checks, logs, alerts, rollback and incident handling.
5. **Evidence:** commit, CI run, test result, Terraform plan or deployment rollout. Never substitute an architecture diagram for execution evidence.

## Safety and scope

No Azure infrastructure is applied by this catalogue. Do not commit credentials, private keys, populated tfvars, Terraform state or production data. Any cloud apply or production release requires a reviewed plan, approved change window, protected identity and explicit authorization.
