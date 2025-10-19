# Devcontainer: MySQL service

This devcontainer config starts a MySQL 8.0 service for local development. The MySQL service is defined in `docker-compose.yml` and initialized with SQL files located in `./db/init`.

Default credentials (as configured in `.devcontainer/docker-compose.yml`):

- Host (from host machine): localhost
- Port: 3306
- Database: sampledb
- User: appuser
- Password: apppassword
- Root password: rootpassword

Connection string examples

- TCP/URI (from host):
  - mysql://appuser:apppassword@localhost:3306/sampledb

- From inside the devcontainer workspace (compose network):
  - mysql://appuser:apppassword@db:3306/sampledb

- JDBC:
  - jdbc:mysql://localhost:3306/sampledb?user=appuser&password=apppassword

How to test the DB is up and initialized

1. Start the compose services (Codespaces starts these automatically; locally run):

```bash
docker compose -f .devcontainer/docker-compose.yml up --build -d
```

2. Verify the containers are running:

```bash
docker compose -f .devcontainer/docker-compose.yml ps
```

3. Watch MySQL logs for initialization messages (look for lines indicating database created and init scripts executed):

```bash
docker compose -f .devcontainer/docker-compose.yml logs -f db
```

4. Use the MySQL client from the `db` container to run a quick query (the official MySQL image includes the client):

```bash
docker compose -f .devcontainer/docker-compose.yml exec db \
  mysql -uappuser -papppassword sampledb -e "SELECT 1;"
```

If the command prints `+----+` and `| 1 |` (or simply returns 0) the DB is responsive.

5. Alternatively, connect from your host with a local MySQL client:

```bash
mysql -h 127.0.0.1 -P 3306 -u appuser -p sampledb
# enter password: apppassword
```

Notes

- Initialization scripts in `.devcontainer/db/init` only run when the MySQL data volume is empty. To force reinitialization you must stop the compose stack and remove the named volume (this will delete database data):

```bash
docker compose -f .devcontainer/docker-compose.yml down
docker volume rm db2openapi_db_data
docker compose -f .devcontainer/docker-compose.yml up -d
```

- For Codespaces, the `devcontainer.json` is configured to `runServices: ["db"]` so the MySQL service will be started automatically when the Codespace builds.

- Consider replacing plaintext passwords with Codespaces secrets or an env-file for shared repositories.
