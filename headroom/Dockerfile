FROM ghcr.io/chopratejas/headroom:latest

ENV HEADROOM_HOST=0.0.0.0

EXPOSE 8787

ENTRYPOINT ["sh", "-c", "exec headroom proxy --host 0.0.0.0 --port ${PORT:-8787}"]
