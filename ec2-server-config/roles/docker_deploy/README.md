# docker_deploy Role

An Ansible role to install Docker + Docker Compose v2 and deploy containers using a compose file.

## Responsibilities

- Installs Docker and dependencies
- Installs Docker Compose v2 plugin
- Ensures Docker service is running
- Copies docker-compose.yaml to the target host
- Logs into Docker Hub (if credentials are provided)
- Brings the stack up using community.docker.docker_compose_v2

## Defaults

See defaults in defaults/main.yaml.

## Expected Variables

These can be overridden via playbook vars or vars_files:

- docker_compose_version
- docker_compose_src
- docker_compose_dest
- container_names
- docker_hub_username (optional)
- docker_hub_password (optional)

## Example Use

Include the role in your playbook:

- roles:
    - docker_deploy
