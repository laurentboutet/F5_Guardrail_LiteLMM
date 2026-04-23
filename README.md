# LiteLLM + F5 templated local test

## Run

```bash
cp .env.example .env
# edit .env
docker compose up --build
```

## To test it 
```bash
curl -X POST http://localhost:4000/chat/completions \
  -H "Authorization: Bearer $LITELLM_MASTER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "calypso-openai", 
    "messages": [{"role": "user", "content": "test prompt"}],
    "guardrails": ["f5-request-scan", "f5-response-scan"]
  }'
  ```

## Notes

- Secrets stay in `.env`.
- `config.yaml.tmpl` is rendered at container startup with `envsubst`.
- You can switch request/response behavior with `metadata.f5_mode` set to `single` or `split`.
