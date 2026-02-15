# Node.js Application Deployment

Ansible playbook to deploy a Node.js application with PM2 process manager on Ubuntu/Debian servers.

## Features

- Creates a dedicated non-root user for the application
- Installs Node.js and npm
- Deploys application from a tar.gz archive
- Installs PM2 globally for process management
- Zero-downtime deployments (reload vs restart)
- Configures PM2 to start on system boot via systemd
- Persists PM2 process list across reboots

## Prerequisites

- Ansible 2.9+
- Target server running Ubuntu/Debian
- Node.js application packaged as tar.gz
- SSH access with sudo privileges

## Files

| File | Description |
|------|-------------|
| `deploy-node.yaml` | Main playbook for Node.js deployment |
| `node-project-vars.yaml` | Variables (app user, directory, name) |
| `hosts` | Inventory file with server details |
| `ansible.cfg` | Ansible configuration |

## Usage

### Deploy application
```bash
ansible-playbook -i hosts deploy-node.yaml
```

### Check syntax
```bash
ansible-playbook -i hosts deploy-node.yaml --syntax-check
```

### Dry run
```bash
ansible-playbook -i hosts deploy-node.yaml --check
```

## Configuration

Edit `node-project-vars.yaml` to customize:

```yaml
app_user: nodejs
app_dir: /opt/my-node-app
app_name: my-node-app
pm2_service_name: pm2-nodejs
```

## Zero-Downtime Deployment

The playbook implements zero-downtime deployment logic:

1. **First deployment**: Starts the app with `pm2 start`
2. **Subsequent deployments**: Uses `pm2 reload` only when code changes are detected
3. **No unnecessary restarts**: Skips reload if no changes were made

## PM2 Management

### View running processes
```bash
ansible node -i hosts -m shell -a "pm2 list" --become --become-user=nodejs
```

### View application logs
```bash
ansible node -i hosts -m shell -a "pm2 logs my-node-app --lines 50" --become --become-user=nodejs
```

### Restart application
```bash
ansible node -i hosts -m shell -a "pm2 restart my-node-app" --become --become-user=nodejs
```

## Packaging Your Application

Create a tar.gz archive of your Node.js application:

```bash
tar -czvf nodejs-app.tar.gz -C /path/to/your/app .
```

Update the `src` path in `deploy-node.yaml` to point to your archive location.