#!/usr/bin/env bash

EXCLUDE_FILES="ckp_setup.sh"
for file in "${DOTFILES_BASEDIR}"/profiles/okta/helpers/*.sh; do
    if [[ "$EXCLUDE_FILES" != *"$file"*  ]]; then
        echo "helper: $file"
        # shellcheck disable=SC1090
        . "$file"
    fi
done
