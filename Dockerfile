FROM ghcr.io/berriai/litellm:main-stable
WORKDIR /app
RUN apk add --no-cache gettext
COPY config.yaml.tmpl /app/config.yaml.tmpl
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh
EXPOSE 4000
ENTRYPOINT ["/app/entrypoint.sh"]
