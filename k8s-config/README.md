# Kubernetes Config (k8s-config)

This folder contains Ansible and Kubernetes manifests for deploying a basic NGINX workload.

## Files

- **ansible.cfg**: Ansible configuration for this folder.
- **deploy-to-k8s.yaml**: Ansible playbook that applies the Kubernetes manifests.
- **nginx-deployment.yaml**: Deployment and Service resources for NGINX.

## Usage

From this folder:

1. Ensure kubectl is configured to point at your cluster.
2. Run the playbook:
   - ansible-playbook deploy-to-k8s.yaml

## Notes

- The service is of type LoadBalancer.
- Adjust resource requests/limits in nginx-deployment.yaml to match your cluster capacity.
