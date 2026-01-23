compose := env_var_or_default('COMPOSE_CLI', 'docker-compose') \
    + " -f InvenTree/contrib/container/docker-compose.yml" \
    + " --env-file InvenTree/contrib/container/.env" \
    + " --env-file .env"

@help:
    just --list

@compose *args:
    {{ compose }} {{ args }}
