#!/bin/sh
set -eu
pid=$(systemctl show --property=MainPID --value sing-box.service)
case "$pid" in ''|0|*[!0-9]*) exit 0 ;; esac
errors=$(journalctl --no-pager --unit=sing-box.service --since='90 seconds ago' _PID="$pid" --output=cat | grep -Fc 'failed to send handshake initiation: unsupported operation' || true)
[ "$errors" -ge 3 ] || exit 0
systemctl restart sing-box.service
