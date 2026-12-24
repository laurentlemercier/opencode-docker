
#!/bin/sh
set -e

export HOME=/home/opencode
export USER=opencode
export LOGNAME=opencode

# Vérification : refuser tout démarrage en root
if [ "$(id -u)" -eq 0 ]; then
    echo "ERROR: OpenCode must not run as root." >&2
    exit 1
fi

exec "$@"
