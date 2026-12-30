#!/bin/bash
mkdir -p "$1"
chown root:"$2" "$1"
chmod 2750 "$1"
cat << INNER > /etc/logrotate.d/app
$1/*.log {
    daily
    missingok
    notifempty
    create 0640 root $2
}
INNER
