#!/usr/bin/env bash
# Starts rpcbind (the portmapper). Without one, FPGA Editor stalls ~70s on
# an RPC timeout before it opens.
#
# Only runs when RPCBIND=1, which run-docker.sh sets off the host network:
# under --net=host a portmapper in here would listen on port 111 of the
# host itself (and clash with one the host already runs). The check is done
# here, before sudo, because sudo resets the environment.
set -euo pipefail

[[ "${RPCBIND:-0}" == 1 ]] || exit 0
pgrep -x rpcbind >/dev/null && exit 0

if (( EUID == 0 )); then
    exec /sbin/rpcbind
else
    exec sudo -n /sbin/rpcbind
fi
