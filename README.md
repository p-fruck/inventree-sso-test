# Inventree SSO test

A simple SSO test setup for inventree.
Use `git clone --recurse-submodules` to include the InvenTree submodule.
The submodule contains the upstream docker-compose definition, this repo override the upstream setup with the config provided by `compose.sso.yml` to declaratively configure an SSO provider.
Local settings like InvenTree version and HTTP ports are configured via `.env`.

Use `just compose` to invoke docker compose with the correct configuration.

For the initial setup run `just setup` followed by `just compose up` to perform the initial setup, create an admin account and run the containers.

Login using this admin account and check `Enable SSO` and `Enable SSO registration` in the admin settings to enable SSO login.

SSO users are statically configured in the `compose.sso.yml`. The following logins (`<username>:<password>`) are available:

- Admin: `admin:admin`. Groups: inventree-admin

The first SSO login will timeout because the SSO provider performs intial cryptographic actions like key generation.

The oidc-server-mock runs as sidecar in the same network namespace as the inventree-server, as inventree must reach the SSO provider using the same localhost URL as the user.
