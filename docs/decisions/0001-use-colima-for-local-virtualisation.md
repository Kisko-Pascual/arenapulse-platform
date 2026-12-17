# ADR-0001 - Use Colima for local virtualisation

## Status

Accepted

## Date

2026-12-17

## Context

ArenaPulse requires a Linux-based environment capable of running
Docker containers and, subsequently, a multi-node Kubernetes cluster.

The development workstation is an Apple Silicon Mac Mini with
16 GiB of physical memory.

The project must operate without additional cloud expenditure.

## Decision

Use Colima with Apple's Virtualization Framework to provision
an ARM64 Ubuntu virtual machine.

Docker Engine runs inside the virtual machine.

The initial resource allocation is:

- 8 virtual CPUs
- 8 GiB of memory
- 35 GiB of container data storage
- VirtioFS filesystem sharing

## Alternatives Considered

### Docker Desktop

Provides an integrated graphical interface and container
management capabilities.

Colima was selected to prioritise CLI-based administration
and direct inspection of the Linux environment.

### Multiple independent virtual machines

Provides greater isolation between Kubernetes nodes.

The additional memory and storage requirements would constrain
the available development hardware.

### AWS EC2

Provides experience with cloud networking, IAM and geographically
distributed infrastructure.

Cloud deployment is deferred because the current account
eligibility does not guarantee a zero-cost environment.

## Positive Consequences

- No additional cloud expenditure.
- Native ARM64 execution.
- Direct access to Linux networking and kernel facilities.
- Reproducible virtual machine configuration.
- Independent development profiles.

## Negative Consequences

- A single physical failure domain.
- Limited memory for distributed databases and monitoring.
- Potential compatibility issues with AMD64-only images.
- Differences between local and cloud networking.

## Review Criteria

Revisit this decision if additional physical resources become
available or an appropriate cloud environment can be provisioned
within the project budget.
