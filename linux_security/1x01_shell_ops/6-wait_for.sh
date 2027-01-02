#!/bin/bash
host="${1:-localhost}"
until nc -z "$host" 80 >/dev/null 2>&1; do
    echo "Waiting..."
    sleep 1
done
echo "Service UP!"
