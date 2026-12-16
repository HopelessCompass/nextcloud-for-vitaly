#!/bin/sh

set -e

. /etc/apache2/envvars

mkdir -p "$APACHE_RUN_DIR"
mkdir -p "$APACHE_LOCK_DIR"
mkdir -p "$APACHE_LOG_DIR"

rm -f "$APACHE_PID_FILE"

exec /usr/sbin/apache2 -D FOREGROUND
