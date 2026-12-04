#!/usr/bin/env bash
# Terragrunt tab completion
complete -o nospace -C /opt/homebrew/bin/terragrunt terragrunt

# OpenTofu tab completion
complete -o nospace -C /opt/homebrew/bin/tofu tofu

# AWS CLI tab completion
complete -C '/usr/local/bin/aws_completer' aws

# Okta tools completions
if [[ -d /opt/okta/etc/bash_completion.d ]]; then
    for completion in /opt/okta/etc/bash_completion.d/*; do
        # shellcheck disable=SC1090
        # source "$completion"
    done
fi
