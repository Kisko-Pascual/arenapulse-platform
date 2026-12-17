# Local Development Environment

## Overview

The ArenaPulse development environment uses Colima to provide
a virtualised Linux environment on macOS.

Docker Engine runs inside the Linux virtual machine, while
development tools run on the macOS host.

## Architecture

```mermaid
flowchart TD
    A[macOS - Apple Silicon] --> B[Colima]
    B --> C[Ubuntu 24.04 LTS]
    C --> D[Docker Engine]
    D --> E[Docker Bridge Network]
    E --> F[Nginx Container]

    G[Browser] --> H[localhost:8080]
    H --> F
```

## Host Configuration

| Property | Value |
|---|---|
| Platform | Apple Silicon |
| Architecture | ARM64 |
| CPU cores | 12 |
| Physical memory | 16 GiB |

## Virtual Machine Configuration

| Property | Value |
|---|---|
| Profile | arenapulse |
| Operating system | Ubuntu 24.04.4 LTS |
| Architecture | aarch64 |
| Virtual CPUs | 8 |
| Memory | 8 GiB |
| Data disk | 35 GiB |
| Filesystem sharing | VirtioFS |
| Virtualisation | VZ |
| Runtime | Docker |

## Provisioning

```bash
colima start \
  --profile arenapulse \
  --cpu 8 \
  --memory 8 \
  --disk 35 \
  --vm-type vz \
  --mount-type virtiofs \
  --runtime docker
```

## Network Configuration

The following addresses were observed during initial provisioning
and may change when the environment is recreated.

| Component | Address |
|---|---|
| Virtual machine | 192.168.5.1/24 |
| Default gateway | 192.168.5.2 |
| DNS resolver | 192.168.5.1 |
| Docker bridge | 172.17.0.1/16 |
| Nginx container | 172.17.0.2 |
| Published endpoint | 127.0.0.1:8080 |

## Initial Container Deployment

```bash
docker run -d \
  --name arenapulse-nginx \
  --memory 128m \
  --cpus 0.5 \
  -p 127.0.0.1:8080:80 \
  nginx:alpine
```

## Validation

```bash
colima status --profile arenapulse
docker context show
docker version
docker ps
docker stats --no-stream
curl -I http://127.0.0.1:8080
```

Expected HTTP response:

```text
HTTP/1.1 200 OK
```

## Resource Management

Container resource limits are enforced using Linux cgroups v2.

| Resource | Limit |
|---|---|
| Memory | 128 MiB |
| CPU | 0.5 CPU |

## Operational Commands

### Start the environment

```bash
colima start --profile arenapulse
```

### Stop the environment

```bash
colima stop --profile arenapulse
```

### Access the Linux virtual machine

```bash
colima ssh --profile arenapulse
```

### Start the existing Nginx container

```bash
docker start arenapulse-nginx
```

## Known Limitations

- All workloads share a single physical host.
- Memory-intensive services require capacity planning.
- Container images must support ARM64 or compatible emulation.
- Local network addresses may change after reprovisioning.
- The initial Nginx deployment is manually managed.
