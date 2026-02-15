# Nexus Repository Manager Deployment

Ansible playbook to install and configure Sonatype Nexus Repository Manager on Ubuntu/Debian servers.

## Features

- Installs Java 11 JRE (required for Nexus)
- Creates dedicated nexus system user and group
- Downloads and installs Nexus Repository Manager
- Configures Nexus as a systemd service
- Sets proper file ownership and permissions
- Waits for Nexus to be ready and displays access information

## Prerequisites

- Ansible 2.9+
- Target server running Ubuntu/Debian
- Minimum 4GB RAM recommended
- Root or sudo access

## Files

| File | Description |
|------|-------------|
| `deploy-nexus.yaml` | Main playbook for Nexus installation |
| `nexus-project-vars.yaml` | Variables (version, paths, user config) |
| `hosts` | Inventory file with server details |
| `ansible.cfg` | Ansible configuration |
| `nexus.sh` | Bash script equivalent (reference) |

## Usage

### Deploy Nexus
```bash
ansible-playbook -i hosts deploy-nexus.yaml
```

### Check syntax
```bash
ansible-playbook -i hosts deploy-nexus.yaml --syntax-check
```

### Dry run
```bash
ansible-playbook -i hosts deploy-nexus.yaml --check
```

## Post-Installation

1. Access Nexus at `http://<server-ip>:8081`
2. Login with username: `admin`
3. Get initial password:
   ```bash
   ssh root@<server-ip> "cat /opt/sonatype-work/nexus3/admin.password"
   ```
4. Change password on first login

## Configuration

Edit `nexus-project-vars.yaml` to customize:

```yaml
nexus_version: "3.88.0-08"
nexus_install_dir: "/opt/nexus"
nexus_data_dir: "/opt/sonatype-work"
nexus_user: "nexus"
nexus_group: "nexus"
nexus_port: 8081
```

## Maintenance

### Restart Nexus
```bash
ansible nexus_servers -i hosts -m systemd -a "name=nexus state=restarted" --become
```

### Check service status
```bash
ansible nexus_servers -i hosts -m shell -a "systemctl status nexus" --become
```