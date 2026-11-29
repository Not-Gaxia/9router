FROM decolua/9router:latest

ENV DATA_DIR=/app/data \
    HOSTNAME=0.0.0.0 \
    PORT=20128

EXPOSE 20128
