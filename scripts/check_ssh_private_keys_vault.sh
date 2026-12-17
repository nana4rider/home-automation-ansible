#!/bin/sh

set -eu

failed=0

for path; do
    [ -f "$path" ] || continue

    IFS= read -r first_line <"$path" || :
    case "$first_line" in
    "\$ANSIBLE_VAULT;"*) ;;
    *)
        printf '%s\n' "Not Ansible Vault encrypted: $path" >&2
        failed=1
        ;;
    esac
done

if [ "$failed" -ne 0 ]; then
    printf '%s\n' 'Encrypt these SSH private key files with ansible-vault before committing.' >&2
    exit 1
fi
