# Ansible Distro Check (Clean Version)

Minimal setup to copy a distro detection script to all hosts and run it.

## Files
- ansible.cfg — config pointing to inventory
- inventory.ini — your hosts
- playbook.yml — main playbook
- files/detect_distro.sh — bash script

## Usage
1. Edit `inventory.ini` to add your hosts.
2. Test connection:
   ```
   ansible all -m ping
   ```
3. Run playbook:
   ```
   ansible-playbook playbook.yml -K
   ```
   (use `-K` for sudo if copying to `/usr/local/bin`).

To avoid sudo:
```
ansible-playbook playbook.yml -e "script_dest=/home/$(whoami)/bin/detect_distro.sh"
```
