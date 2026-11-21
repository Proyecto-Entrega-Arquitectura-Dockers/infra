#!/usr/bin/env bash
# Genera un certificado autofirmado para el laboratorio (NGINX en 10.43.98.199).
set -e
sudo mkdir -p /etc/nginx/ssl
sudo openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
  -keyout /etc/nginx/ssl/sso.key -out /etc/nginx/ssl/sso.crt \
  -subj "/C=CO/O=Javeriana/CN=sso.local"
sudo nginx -t && sudo systemctl reload nginx
