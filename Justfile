compose := env_var_or_default('COMPOSE_CLI', 'docker-compose') \
    + " -f InvenTree/contrib/container/docker-compose.yml" \
    + " -f compose.sso.yml" \
    + " --env-file InvenTree/contrib/container/.env" \
    + " --env-file .env"

@help:
    just --list

@setup:
    {{ compose }} run --rm inventree-server invoke update
    {{ compose }} run --rm inventree-server invoke superuser


@compose *args:
    {{ compose }} {{ args }}
