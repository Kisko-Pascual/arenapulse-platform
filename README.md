# ArenaPulse Platform

A cloud-native, event-driven gaming analytics platform built
as a hands-on DevOps and infrastructure engineering laboratory.

## Overview

ArenaPulse simulates a real-time gaming environment using
synthetic player activity and event-driven microservices.

The project explores infrastructure automation, container
orchestration, distributed systems, observability, security
and operational resilience.

## Project Status

Active development.

The current implementation provides a local Linux environment,
Docker Engine and a containerised Nginx deployment.

## Technology Stack

| Category | Technology | Status |
|---|---|---|
| Operating system | Ubuntu Linux | Implemented |
| Virtualisation | Colima | Implemented |
| Containerisation | Docker | Implemented |
| Infrastructure as Code | Terraform | Planned |
| Configuration management | Ansible | Planned |
| Orchestration | Kubernetes / k3d | Planned |
| Continuous integration | GitHub Actions | Planned |
| Continuous deployment | Argo CD | Planned |
| Messaging | Apache Kafka | Planned |
| Database | Apache Cassandra | Planned |
| Search and logging | OpenSearch | Planned |
| Monitoring | Prometheus | Planned |
| Visualisation | Grafana | Planned |
| Alerting | Alertmanager | Planned |
| Security scanning | Trivy | Planned |
| Runtime security | Falco | Planned |
| Policy enforcement | Kyverno | Planned |
| Cloud infrastructure | AWS | Deferred |

## Engineering Objectives

- Provision reproducible infrastructure using Terraform.
- Automate configuration management.
- Deploy and operate a multi-node Kubernetes cluster.
- Implement continuous integration and GitOps delivery.
- Process synthetic gaming events in real time.
- Monitor infrastructure and application performance.
- Implement security controls throughout the delivery lifecycle.
- Test failure recovery and operational resilience.
- Maintain technical documentation and operational runbooks.

## Repository Strategy

The project uses two complementary repositories.

| Repository | Platform | Responsibility |
|---|---|---|
| arenapulse-platform | GitLab | Infrastructure, applications and documentation |
| arenapulse-ci | GitHub | CI automation and validation workflows (planned) |

GitLab serves as the authoritative source for platform configuration.

## Local Environment

The local development environment runs on Apple Silicon using
an ARM64 Ubuntu virtual machine managed by Colima.

| Resource | Allocation |
|---|---|
| Virtual CPUs | 8 |
| Memory | 8 GiB |
| Container data disk | 35 GiB |
| Container runtime | Docker |
| Virtualisation | Apple Virtualization Framework |

See the [local environment documentation](docs/architecture/local-environment.md).

## Architecture Decisions

Architecture Decision Records document technical choices,
alternatives and operational trade-offs.

- [ADR-0001 - Local virtualisation with Colima](docs/decisions/0001-use-colima-for-local-virtualisation.md)

## Development Roadmap

- [x] Configure the local development environment
- [x] Provision the Linux virtual machine
- [x] Validate Docker networking and resource isolation
- [x] Establish repository configuration
- [ ] Implement Infrastructure as Code
- [ ] Deploy Kubernetes
- [ ] Implement CI/CD
- [ ] Develop event-driven microservices
- [ ] Deploy the observability stack
- [ ] Implement security controls
- [ ] Perform resilience testing
- [ ] Document operational procedures

## Cost Management

The laboratory is designed to operate without additional
cloud expenditure.

Cloud deployments remain deferred until a suitable
zero-cost environment is available.

## Limitations

The local environment runs on a single physical host.

It supports experimentation with distributed workloads and
node-level failures, while physical host failure remains
a single point of failure.
