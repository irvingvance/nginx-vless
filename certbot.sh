#!/bin/bash
docker run -it --rm --name certbot \
  -v "./certbot/conf:/etc/letsencrypt" \
  -v "./certbot/www:/var/www/certbot" \
  certbot/certbot certonly --webroot -w /var/www/certbot -d <domain>  --agree-tos --register-unsafely-without-email # --dry-run
