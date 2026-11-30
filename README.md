# CSE412 MCP Server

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

| Variable | Description |
|---|---|
| `DATABASE_HOST`, `DATABASE_PORT` | PostgreSQL server host and port (typically `5432`). |
| `DATABASE_NAME` | Name of the existing PostgreSQL database. |
| `DATABASE_USER`, `DATABASE_PASSWORD` | Credentials used to connect to PostgreSQL. |

### Transport

| Variable | Description |
|---|---|
| `TRANSPORT_PROTOCOL` | One of `http`, `sse`, or `stdio`. Defaults to `http`. |
| `HTTP_HOST`, `HTTP_PORT` | Bind address for the HTTP listener. Only used when `TRANSPORT_PROTOCOL=http`. |
| `SSE_HOST`, `SSE_PORT` | Bind address for the SSE listener. Only used when `TRANSPORT_PROTOCOL=sse`. |

With `stdio`, the host and port variables are ignored. The HTTP and SSE ports default to the same value, so change one if you ever run both at once.

## Database initialization

Initializing the database **drops and recreates all tables** (`drop_tables.sql`, `create_tables.sql`, `add_relationships.sql`) and loads the bundled dataset from `src/sql/dump.sql`. Any existing data in those tables is lost. No Steam API key or target account is required.