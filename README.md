# Linux Systems Administration & Automation on AWS

A hands-on Linux systems administration and cloud infrastructure project built on Amazon Web Services (AWS).

I am developing a realistic Linux administration environment to simulate the responsibilities of a Linux Systems Administrator / Cloud Operations Engineer managing servers in a cloud environment.

The project starts with practical administration of an Amazon Linux 2023 EC2 instance and will progressively expand into a small multi-server environment, introducing centralised management, configuration automation, monitoring and infrastructure as code.

My objective is to develop practical, demonstrable skills in Linux administration, AWS, Bash scripting, Ansible and cloud operations.

## Project Objectives

- Build and administer Linux servers hosted on AWS.
- Develop practical Linux command-line and system administration skills.
- Manage users, groups, permissions, processes, services and storage.
- Securely administer EC2 instances using AWS Systems Manager.
- Expand from a single server to a small multi-server environment.
- Automate repetitive administration tasks using Bash and Ansible.
- Implement centralised monitoring, logging and alerting.
- Investigate and resolve realistic infrastructure incidents.
- Provision and manage infrastructure using Infrastructure as Code (IaC).
- Document practical work, troubleshooting procedures and technical decisions.

## Architecture

The project is hosted in AWS Europe (London), `eu-west-2`.

The initial environment includes:

- **Amazon VPC:** Isolated virtual network (`10.0.0.0/16`).
- **Public subnet:** Provides internet connectivity through an Internet Gateway.
- **Private subnet:** Isolated subnet without direct internet routing.
- **Internet Gateway:** Provides internet connectivity for resources in the public subnet.
- **Amazon S3 Gateway Endpoint:** Provides private connectivity to Amazon S3.
- **Amazon EC2:** Amazon Linux 2023 server used for practical administration exercises.
- **AWS Systems Manager:** Secure remote administration without requiring inbound SSH access.

The architecture will progressively expand to support multiple Linux servers and centralised administration.

![AWS Linux Administration Architecture](diagrams/linux-admin-aws-architecture.png)

The environment is designed to minimise unnecessary AWS expenditure while following sensible security practices.

## Technologies and Tools

| Category | Technologies |
|---|---|
| Cloud platform | AWS |
| Operating system | Amazon Linux 2023 |
| Linux administration | Linux CLI, Bash |
| Configuration management | Ansible |
| Infrastructure as Code | AWS CloudFormation, Terraform |
| Remote administration | AWS Systems Manager |
| Monitoring and logging | Amazon CloudWatch |
| Scripting | Bash, Python |
| Version control | Git, GitHub |
| Development environment | Visual Studio Code |

Technologies will be introduced progressively as the project develops.

## Project Development Roadmap

### Stage 1 — Linux Systems Administration

Build a strong foundation in practical Linux administration using an Amazon Linux 2023 EC2 instance.

Planned exercises include:

- [x] User and group management.
- [ ] File permissions, ownership and shared directory access.
- [ ] Package management and software installation.
- [ ] Process management and system resource monitoring.
- [ ] Service management using systemd.
- [ ] Disk space, storage and memory management.
- [ ] Networking and connectivity troubleshooting.
- [ ] Log analysis and system diagnostics.
- [ ] Linux security and access management.
- [ ] Bash scripting and administrative automation.

### Stage 2 — Multi-Server Environment

Expand the environment to simulate a small organisation operating multiple Linux servers.

Planned activities:

- Deploy additional Amazon Linux EC2 instances.
- Assign different roles to servers, such as web, application and administration.
- Configure secure communication and access.
- Manage users, permissions and services across multiple machines.
- Practise routine maintenance and troubleshooting across the environment.

### Stage 3 — Centralised Management

Introduce tools and practices for administering multiple servers efficiently.

Planned activities:

- Use AWS Systems Manager to manage multiple EC2 instances.
- Execute commands across selected instances.
- Monitor server availability and system health.
- Establish consistent administration procedures.
- Investigate and respond to operational alerts.

### Stage 4 — Configuration Management with Ansible

Introduce Ansible to automate repetitive administration tasks across multiple Linux servers.

Planned activities:

- Install and configure Ansible.
- Create an inventory of managed Linux servers.
- Establish secure connectivity between the control node and managed hosts.
- Write and execute Ansible playbooks.
- Automate user and group management.
- Automate package installation and service configuration.
- Apply consistent configurations across multiple servers.
- Use Ansible roles and reusable playbooks.

### Stage 5 — Monitoring and Troubleshooting

Develop operational monitoring and incident-response capabilities.

Planned activities:

- Configure Amazon CloudWatch monitoring.
- Monitor CPU, memory, disk and system performance.
- Create dashboards and alarms.
- Investigate service failures and resource exhaustion.
- Simulate network and connectivity problems.
- Analyse system logs and identify root causes.
- Document incidents, investigations and resolutions.

### Stage 6 — Infrastructure as Code and Automation

Develop repeatable infrastructure deployment and management practices.

Planned activities:

- Maintain AWS infrastructure using CloudFormation and Terraform.
- Automate infrastructure provisioning.
- Use Bash and Python for administration tasks.
- Integrate infrastructure deployment with Git workflows.
- Explore automated configuration and deployment processes.

## Operational Scenarios

The project will simulate realistic support tickets and infrastructure incidents, including:

- High CPU or memory utilisation.
- Insufficient disk space.
- Failed or unavailable services.
- Network connectivity problems.
- Incorrect file permissions and access errors.
- User account and authentication issues.
- Failed package installations or updates.
- Problems with remote server administration.
- Configuration inconsistencies between servers.

Each scenario will be documented with:

1. Problem description and symptoms.
2. Investigation and diagnostic commands.
3. Findings and root-cause analysis.
4. Resolution and verification.
5. Preventive measures and lessons learned.

## Security Approach

Security will be incorporated throughout the project.

Key considerations include:

- IAM roles and least-privilege permissions.
- No unnecessary inbound security group rules.
- AWS Systems Manager instead of direct SSH administration where appropriate.
- Secure network architecture and subnet isolation.
- Appropriate Linux users, groups and file permissions.
- Secure handling of credentials and configuration.
- Regular software updates and security maintenance.
- Monitoring and review of system activity.

## Cost Management

The project is designed to keep AWS expenditure as low as reasonably possible.

- Use small EC2 instance types suitable for learning.
- Build a small multi-server environment rather than deploying a large fleet.
- Start and stop instances as required.
- Avoid unnecessary NAT Gateways and load balancers.
- Monitor AWS expenditure and remove unused resources.
- Use Infrastructure as Code to make deployments reproducible and easier to dismantle.

## Repository Structure

```text
linux-systems-administration-aws/
│
├── cloudformation/
│   ├── 01-network.yaml
│   ├── 02-security.yaml
│   └── 03-compute.yaml
│
├── diagrams/
│   ├── linux-admin-aws-architecture.drawio
│   └── linux-admin-aws-architecture.png
│
├── docs/
│   ├── evidence/
│   │   ├── users-and-groups/
│   │   └── file-permissions/
│   │
│   └── linux-administration/
│
├── scripts/
│   ├── start-instance.sh
│   └── stop-instance.sh
│
├── README.md
└── LICENSE
```

Additional directories will be introduced as the project expands, including Ansible playbooks, inventories, monitoring configurations and operational documentation.

## Learning Approach

I am following a practical, progressive learning approach:

1. Understand the underlying Linux or cloud technology.
2. Carry out administration tasks manually.
3. Investigate realistic operational problems.
4. Verify and document the results.
5. Identify opportunities for automation.
6. Implement and test automated solutions.

This approach allows me to develop a solid understanding of the systems I am managing before introducing automation.

## Disclaimer

This is an educational portfolio project. All infrastructure is deployed in a personal AWS environment for learning, experimentation and demonstration purposes.