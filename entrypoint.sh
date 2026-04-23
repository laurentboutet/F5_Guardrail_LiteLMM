#!/bin/sh
set -eu
: "${OPENAI_API_KEY:?missing}"
: "${LITELLM_MASTER_KEY:?missing}"
: "${F5_REQ_URL:?missing}"
: "${F5_REQ_KEY:?missing}"
: "${F5_REQ_PROJECT:?missing}"
: "${F5_RESP_URL:?missing}"
: "${F5_RESP_KEY:?missing}"
: "${F5_RESP_PROJECT:?missing}"
: "${F5_SHARED_PROJECT:?missing}"
envsubst < /app/config.yaml.tmpl > /app/config.yaml
exec litellm --config /app/config.yaml
