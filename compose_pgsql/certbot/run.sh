#!/bin/sh
set -eu
trap 'exit 0' TERM INT

pause() {
    sleep "$1" &
    wait $! || true
}

while :; do
    if [ ! -s /etc/letsencrypt/live/site/fullchain.pem ]; then
        if ! certbot certonly --webroot -w /var/www/certbot \
            --cert-name site -d "$DOMAIN" --email "$CERTBOT_EMAIL" \
            --agree-tos --non-interactive; then
            echo 'Initial certificate issuance failed; retrying in 1 hour.' >&2
            pause 3600
            continue
        fi
    else
        if ! certbot renew --non-interactive --no-random-sleep-on-renew; then
            echo 'Certificate renewal failed; retrying in 1 hour.' >&2
            pause 3600
            continue
        fi
    fi
    pause 43200
done
