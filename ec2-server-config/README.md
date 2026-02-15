# 🐳 EC2 Docker Deployment with Ansible

Automated Docker container deployment on AWS EC2 instances using Ansible and Docker Compose.

## Overview

This project demonstrates infrastructure automation by deploying containerized applications to AWS EC2 servers. It showcases:

- **Configuration Management** with Ansible
- **Container Orchestration** with Docker Compose
- **Secrets Management** with Ansible Vault
- **Idempotent Deployments** with proper state management

## Features

| Feature | Description |
|---------|-------------|
| 🔒 Secure Credentials | Docker Hub credentials encrypted with Ansible Vault |
| ✅ Validation | Docker Compose file validation before deployment |
| 🏥 Health Checks | Container health verification post-deployment |
| 🏷️ Tagged Tasks | Selective task execution with Ansible tags |
| 🔄 Clean Deployments | Stops old containers before deploying new ones |
| 📁 Proper Permissions | Directory creation with correct ownership |

## Project Structure

```
ec2-server-config/
├── docker-deploy.yaml       # Main Ansible playbook
├── docker-compose.yaml      # Container definitions
├── ec2-server-vars.yaml     # Variables (with encrypted secrets)
├── hosts                    # Inventory file
├── ansible.cfg              # Ansible configuration
├── .vault_pass              # Vault password (git-ignored)
├── .gitignore
└── README.md
```

## Prerequisites

- Ansible 2.9+
- Python 3.x on EC2 instances
- AWS EC2 instance running Amazon Linux 2
- SSH key pair for EC2 access

### Install Required Collections

```bash
ansible-galaxy collection install community.docker
```

## Quick Start

### 1. Configure Inventory

Update the `hosts` file with your EC2 instance details:

```ini
[ec2_servers]
your-ec2-ip ansible_user=ec2-user ansible_ssh_private_key_file=~/.ssh/your-key.pem
```

### 2. Set Up Credentials

Encrypt your Docker Hub credentials:

```bash
# Create vault password file
echo "your-vault-password" > .vault_pass
chmod 600 .vault_pass

# Encrypt credentials
ansible-vault encrypt_string 'your-dockerhub-username' --name 'docker_hub_username'
ansible-vault encrypt_string 'your-dockerhub-password' --name 'docker_hub_password'
```

Add the encrypted values to `ec2-server-vars.yaml`.

### 3. Deploy

```bash
# Full deployment
ansible-playbook -i hosts docker-deploy.yaml

# With vault password prompt
ansible-playbook -i hosts docker-deploy.yaml --ask-vault-pass
```

## Usage

### Run Specific Tasks

```bash
# Install packages only
ansible-playbook -i hosts docker-deploy.yaml --tags packages

# Deploy containers only
ansible-playbook -i hosts docker-deploy.yaml --tags deploy

# Verify container status
ansible-playbook -i hosts docker-deploy.yaml --tags verify

# Combine multiple tags
ansible-playbook -i hosts docker-deploy.yaml --tags "docker,deploy"
```

### Dry Run

```bash
ansible-playbook -i hosts docker-deploy.yaml --check
```

## Configuration

### Variables (`ec2-server-vars.yaml`)

| Variable | Description | Default |
|----------|-------------|---------|
| `docker_compose_version` | Docker Compose version to install | `v2.24.5` |
| `docker_compose_src` | Local path to docker-compose file | `./docker-compose.yaml` |
| `docker_compose_dest` | Remote deployment path | `/home/ec2-user/app/docker-compose.yml` |
| `docker_hub_username` | Docker Hub username (encrypted) | - |
| `docker_hub_password` | Docker Hub password (encrypted) | - |
| `container_names` | List of containers to verify | `[nodejs-app]` |

## Security Best Practices

1. **Use Ansible Vault** — Never commit plain-text credentials
2. **SSH Key Authentication** — Avoid password-based SSH
3. **Restrict SSH Access** — Configure AWS Security Groups properly
4. **Git-ignore Secrets** — `.vault_pass` and `*.pem` files excluded
5. **IAM Roles** — Use EC2 instance roles when possible

## Troubleshooting

### SSH Permission Denied

```bash
chmod 600 ~/.ssh/your-key.pem
```

### Docker Daemon Not Running

```bash
# Check on EC2 instance
sudo systemctl status docker
sudo systemctl start docker
```

### Container Startup Issues

```bash
# View container logs
ssh ec2-user@your-ec2-ip "docker-compose -f /home/ec2-user/app/docker-compose.yml logs"
```

### Vault Password Issues

```bash
# Change vault password
ansible-vault rekey ec2-server-vars.yaml
```

## What I Learned

- Automating cloud infrastructure with Ansible
- Managing secrets securely with Ansible Vault
- Docker container orchestration on remote servers
- Writing idempotent playbooks with proper conditionals
- Implementing health checks and deployment verification

## Related Projects

- [Nexus Repository Deployment](../nexus-project/) — Automated Nexus installation
- [Node.js PM2 Deployment](../node-project/) — Zero-downtime Node.js deployments

## License

MIT