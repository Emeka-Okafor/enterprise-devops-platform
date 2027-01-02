# Ansible Configuration Management

## Overview

This directory contains Ansible automation for configuring and managing application servers across development, staging and production environments.

## Project Structure

```text
ansible/
├── ansible.cfg
├── inventories/
│   ├── dev/
│   ├── staging/
│   └── prod/
├── playbooks/
│   └── webserver.yml
└── roles/
    ├── common/
    │   ├── defaults/
    │   └── tasks/
    └── nginx/
        ├── defaults/
        ├── handlers/
        ├── tasks/
        └── templates/
```

## Ansible Roles

### Common Role
Installs essential server utilities:

- Git
- Curl
- Unzip
- Wget

### Nginx Role

Automates:

- Nginx installation.
- Nginx service management.
- Dynamic configuration using Jinja2 templates.
- Configuration validation.
- Automatic service restart when configuration changes.

## Environments

The project supports three environments:

- Development
- Staging
- Production

Each environment has its own inventory and web server variables.

## Running the Playbook

Development:

```bash
ansible-playbook -i inventories/dev/hosts playbooks/webserver.yml
```

Staging:

```bash
ansible-playbook -i inventories/staging/hosts playbooks/webserver.yml
```

Production:

```bash
ansible-playbook -i inventories/prod/hosts playbooks/webserver.yml
```

These commands require configured server addresses and SSH access.

## Automation Validation

GitHub Actions automatically validates:

- Development inventory.
- Staging inventory.
- Production inventory.
- Ansible playbook syntax.

## Security

Production deployments should use SSH keys, restricted access and Ansible Vault for sensitive information.
