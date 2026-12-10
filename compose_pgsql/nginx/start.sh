#!/bin/sh
set -eu

cert=/etc/letsencrypt/live/site/fullchain.pem
key=/etc/letsencrypt/live/site/privkey.pem
config=/etc/nginx/conf.d/default.conf

fingerprint() {
    if [ -s "$cert" ] && [ -s "$key" ]; then
        sha256sum "$cert" "$key"
    fi
}

render_https() {
    # Only substitute DOMAIN, preserving Nginx variables such as $uri.
    envsubst '${DOMAIN}' < /opt/nginx/https.conf.template > "$config"
}

cp /opt/nginx/default.conf "$config"
current=$(fingerprint)
if [ -n "$current" ]; then
    render_https
fi
nginx -t

# Observe the shared certificate volume without exposing a Podman socket.
(
    while sleep 30; do
        updated=$(fingerprint)
        if [ -n "$updated" ] && [ "$updated" != "$current" ]; then
            cp "$config" /tmp/nginx-last-good.conf
            render_https
            if nginx -t && nginx -s reload; then
                current=$updated
                echo 'TLS certificate loaded; Nginx reloaded.'
            else
                cp /tmp/nginx-last-good.conf "$config"
                echo 'TLS reload failed; keeping previous configuration.' >&2
            fi
        fi
    done
) &
exec nginx -g 'daemon off;'
