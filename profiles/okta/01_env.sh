# set location for weather
CITY="San+Francisco"

# Set TTY for GPG commit signing
export GPG_TTY=$(tty)

# ENV vars for tf.sh
export OKTA_USER=david.bayer

export TFENV_CONFIG_DIR="$HOME/.tfenv"
export PATH="/opt/okta/bin:$HOME/bin:$PATH"
