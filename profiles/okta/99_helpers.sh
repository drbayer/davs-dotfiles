#!/usr/bin/env bash

HELPERS_DIR="${DOTFILES_BASEDIR}/profiles/okta/helpers"
EXCLUDE_FILES="${HELPERS_DIR}/ckp_setup.sh"
for file in "${HELPERS_DIR}"/*.sh; do
    if [[ "$EXCLUDE_FILES" != *"$file"*  ]]; then
        echo "helper: $file"
        # shellcheck disable=SC1090
        . "$file"
    fi
done
