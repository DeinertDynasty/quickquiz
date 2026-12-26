FROM caddy:2-alpine
COPY dist/ /srv/
CMD ["sh", "-c", "exec caddy file-server --root /srv --listen :${PORT:-8080}"]
