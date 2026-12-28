# Linux Systems Administration on AWS

A practical Linux systems administration and cloud operations project built on Amazon Web Services (AWS), using Infrastructure as Code (IaC), Linux command-line tools and real-world operational scenarios.

The project simulates the responsibilities of a junior Linux Systems Administrator / Cloud Operations Engineer, covering infrastructure deployment, system administration, monitoring, troubleshooting, security and incident documentation.

## Project Objectives

- Build and manage a Linux environment hosted on AWS.
- Provision cloud infrastructure using AWS CloudFormation.
- Develop practical Linux administration skills through command-line exercises.
- Configure secure remote administration using AWS Systems Manager.
- Monitor system health, resource utilisation and service availability.
- Investigate and troubleshoot simulated operational incidents.
- Document technical procedures, findings and resolutions.

## Architecture

The following diagram illustrates the AWS infrastructure deployed for this Linux Systems Administration project in the London region (`eu-west-2`).

![AWS Linux Administration Architecture](diagrams/linux-admin-aws-architecture.png)

The initial architecture consists of:

- **Amazon VPC:** Isolated virtual network (`10.0.0.0/16`).
- **Public subnet:** Provides internet connectivity through an Internet Gateway.
- **Private subnet:** Isolated subnet with no direct internet route.
- **Internet Gateway:** Provides internet access for resources in the public subnet.
- **Amazon S3 Gateway Endpoint:** Enables private connectivity to Amazon S3 from the private subnet.
- **Amazon EC2:** Linux server running Amazon Linux 2023.
- **AWS Systems Manager:** Secure remote administration without requiring inbound SSH access.

The infrastructure is designed to minimise unnecessary AWS costs while following security best practices.

## Technologies and Tools

| Category | Technologies |
|---|---|
| Cloud platform | AWS |
| Infrastructure as Code | AWS CloudFormation |
| Operating system | Amazon Linux 2023 |
| Linux administration | Bash, Linux CLI |
| Remote administration | AWS Systems Manager |
| Monitoring | Amazon CloudWatch |
| Version control | Git and GitHub |
| Development environment | Visual Studio Code |

## Project Structure

```text
linux-systems-administration-aws/
│
├── cloudformation/
│   ├── 01-network.yaml
│   ├── 02-security.yaml
│   └── 03-compute.yaml
│
├── diagrams/
│
├── docs/
│   ├── incidents/
│   ├── procedures/
│   └── architecture/
│
├── scripts/
│
├── README.md
└── LICENSE
```

*Additional files and directories will be added as the project develops.*

## Linux Administration Scenarios

The project will use simulated support tickets and operational incidents to develop practical administration skills.

Planned exercises include:

- User and group management.
- File permissions and ownership.
- Package management and software installation.
- Process and service management.
- Disk space and memory monitoring.
- Network configuration and connectivity troubleshooting.
- Log analysis and system diagnostics.
- Bash scripting and administrative automation.
- Security hardening and access management.

## Monitoring and Troubleshooting

The project will investigate common operational issues, including:

- High CPU or memory utilisation.
- Disk space exhaustion.
- Failed or unavailable services.
- Network connectivity problems.
- Permission and access errors.
- Remote administration failures.

Each incident will be documented with the symptoms, investigation, diagnostic commands, root-cause analysis and resolution.

## Security Approach

Security considerations include:

- IAM roles and least-privilege permissions.
- No unnecessary inbound security group rules.
- AWS Systems Manager instead of direct SSH administration.
- Private subnet isolation.
- Secure handling of credentials and configuration.
- CloudWatch monitoring and operational visibility.

## Cost Management

The environment is designed to keep AWS expenditure low.

- Avoid unnecessary NAT Gateways and load balancers.
- Use small EC2 instance types suitable for learning.
- Deploy resources only when required.
- Monitor AWS expenditure and remove unused resources.
- Use CloudFormation to make infrastructure reproducible and easier to tear down.

## Project Roadmap

- [x] Create GitHub repository.
- [x] Build initial VPC architecture using CloudFormation.
- [x] Deploy public and private subnets.
- [x] Configure Internet Gateway and routing.
- [x] Configure S3 Gateway Endpoint.
- [x] Create IAM roles and security groups using CloudFormation.
- [x] Deploy Amazon Linux 2023 EC2 instance.
- [x] Configure Systems Manager remote administration.
- [ ] Implement CloudWatch monitoring.
- [ ] Complete practical Linux administration exercises.
- [ ] Develop Bash automation scripts.
- [ ] Simulate and document operational incidents.
- [ ] Review security and cost optimisation.
- [ ] Complete architecture documentation.

## Disclaimer

This is an educational portfolio project. All infrastructure is deployed in a personal AWS environment for learning, experimentation and demonstration purposes.
