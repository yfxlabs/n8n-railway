FROM n8nio/n8n:2.49.8

# Use Railway's assigned port when available, and retain the upstream startup script.
ENTRYPOINT ["tini", "--"]
CMD ["/bin/sh", "-c", "export N8N_PORT=${PORT:-${N8N_PORT:-5678}}; exec /docker-entrypoint.sh start"]
