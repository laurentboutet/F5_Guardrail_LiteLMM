# LiteLLM + F5 templated local test

## Run

```bash
cp .env.example .env
# edit .env
docker compose up --build
```

## Notes

- Secrets stay in `.env`.
- `config.yaml.tmpl` is rendered at container startup with `envsubst`.
- You can switch request/response behavior with `metadata.f5_mode` set to `single` or `split`.
