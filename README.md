# Steam Library Inspector

## Configuration

Copy `.env.example` to `.env` and fill in the values below.

```dotenv
DATABASE_HOST=
DATABASE_PORT=5432
DATABASE_NAME=
DATABASE_USER=
DATABASE_PASSWORD=

TRANSPORT_PROTOCOL=http

HTTP_HOST=localhost
HTTP_PORT=8000

SSE_HOST=localhost
SSE_PORT=8000
```

### Required

| Variable                             | Description                                         |
| ------------------------------------ | --------------------------------------------------- |
| `DATABASE_HOST`, `DATABASE_PORT`     | PostgreSQL server host and port (typically `5432`). |
| `DATABASE_NAME`                      | Name of the existing PostgreSQL database.           |
| `DATABASE_USER`, `DATABASE_PASSWORD` | Credentials used to connect to PostgreSQL.          |

### Transport

| Variable                 | Description                                                                   |
| ------------------------ | ----------------------------------------------------------------------------- |
| `TRANSPORT_PROTOCOL`     | One of `http`, `sse`, or `stdio`. Defaults to `http`.                         |
| `HTTP_HOST`, `HTTP_PORT` | Bind address for the HTTP listener. Only used when `TRANSPORT_PROTOCOL=http`. |
| `SSE_HOST`, `SSE_PORT`   | Bind address for the SSE listener. Only used when `TRANSPORT_PROTOCOL=sse`.   |

With `stdio`, the host and port variables are ignored. The HTTP and SSE ports default to the same value, so change one if you ever run both at once.

## Database initialization

Initializing the database **drops and recreates all tables** (`drop_tables.sql`, `create_tables.sql`, `add_relationships.sql`) and loads the bundled dataset from `src/sql/dump.sql`. Any existing data in those tables is lost. No Steam API key or target account is required.

## Running the MCP server

Install the project dependencies and start the server with [uv](https://docs.astral.sh/uv/):

```powershell
uv sync
uv run steam-library-inspector
```

Starting the server initializes the PostgreSQL database and then uses the transport configured by `TRANSPORT_PROTOCOL` in `.env`. Because initialization recreates the database tables, only run the server against a database whose contents may be replaced.

## Running the MCP server tests

The default test run uses [tests/conftest.py](tests/conftest.py), which loads `.env`, initializes the database once for the pytest session, and enables tests marked `database` as PostgreSQL integration tests.

```powershell
uv run pytest
```

To run the mocked/unit tests without requiring PostgreSQL, use the `--wo-db` option provided by the fixture. This option skips tests marked `database`:

```powershell
uv run pytest --wo-db
```

Note: Do not run the test while the mcp server is running as this will disrupt the mcp server's connection to the database
