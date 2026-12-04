# set location for weather
# shellcheck disable=2034
CITY="San+Francisco"

# Set TTY for GPG commit signing
# shellcheck disable=2046,2155
export GPG_TTY=$(tty)

# ENV vars for tf.sh
export OKTA_USER=david.bayer

export TFENV_CONFIG_DIR="$HOME/.tfenv"
export PATH="/opt/okta/bin:$HOME/bin:$PATH"
