import os
import re
import secrets
import sys
from pathlib import Path

import psycopg
from psycopg import sql

MCP_USER = "mcp"
DATABASE_CONNECT_TIMEOUT_SECONDS = 30
_mcp_password: str | None = None


def _database_params() -> dict[str, str | int]:
    env_vars = {
        "host": "DATABASE_HOST",
        "port": "DATABASE_PORT",
        "dbname": "DATABASE_NAME",
        "user": "DATABASE_USER",
        "password": "DATABASE_PASSWORD",
    }
    missing = [env_var for env_var in env_vars.values() if not os.getenv(env_var)]
    if missing:
        raise ValueError(f"{', '.join(missing)} must be set in .env")

    values = {key: os.environ[env_var] for key, env_var in env_vars.items()}
    try:
        port = int(values["port"])
    except ValueError as exc:
        raise ValueError("DATABASE_PORT must be an integer") from exc

    return {
        "host": values["host"],
        "port": port,
        "dbname": values["dbname"],
        "user": values["user"],
        "password": values["password"],
        "connect_timeout": DATABASE_CONNECT_TIMEOUT_SECONDS,
    }


def execute_sql(query: str):
    if _mcp_password is None:
        raise RuntimeError("MCP database user has not been initialized")

    db_params = _database_params()
    db_params["user"] = MCP_USER
    db_params["password"] = _mcp_password

    with psycopg.connect(**db_params) as conn:
        with conn.cursor() as cur:
            cur.execute(query)


def _configure_mcp_user(conn, database_name: str, password: str):
    with conn.cursor() as cur:
        cur.execute("SELECT 1 FROM pg_roles WHERE rolname = %s", (MCP_USER,))
        user_exists = cur.fetchone() is not None
        if user_exists:
            cur.execute(
                sql.SQL("REVOKE CONNECT ON DATABASE {} FROM {}").format(
                    sql.Identifier(database_name),
                    sql.Identifier(MCP_USER),
                )
            )
            cur.execute(
                sql.SQL("REVOKE USAGE ON SCHEMA public FROM {}").format(
                    sql.Identifier(MCP_USER)
                )
            )
            cur.execute(
                sql.SQL("REVOKE SELECT ON ALL TABLES IN SCHEMA public FROM {}").format(
                    sql.Identifier(MCP_USER)
                )
            )
            cur.execute(
                sql.SQL("ALTER DEFAULT PRIVILEGES REVOKE SELECT ON TABLES FROM {}").format(
                    sql.Identifier(MCP_USER)
                )
            )
            cur.execute(
                sql.SQL("DROP USER {}").format(sql.Identifier(MCP_USER))
            )
        cur.execute(
            sql.SQL("CREATE USER {} WITH PASSWORD {}").format(
                sql.Identifier(MCP_USER),
                sql.Literal(password),
            )
        )
        cur.execute(
            sql.SQL("GRANT CONNECT ON DATABASE {} TO {}").format(
                sql.Identifier(database_name),
                sql.Identifier(MCP_USER),
            )
        )
        cur.execute(
            sql.SQL("GRANT USAGE ON SCHEMA public TO {}").format(sql.Identifier(MCP_USER))
        )
        cur.execute(
            sql.SQL("GRANT SELECT ON ALL TABLES IN SCHEMA public TO {}").format(
                sql.Identifier(MCP_USER)
            )
        )
        cur.execute(
            sql.SQL("ALTER DEFAULT PRIVILEGES GRANT SELECT ON TABLES TO {}").format(
                sql.Identifier(MCP_USER)
            )
        )


# ---------------------------------------------------------------------------
# Load: stream table rows from PostgreSQL's plain-text dump
# ---------------------------------------------------------------------------

_COPY_FROM_STDIN = re.compile(r"^COPY public\.(\w+) \(([^)]+)\) FROM stdin;$")
_DUMP_TABLES = frozenset({
    "creator",
    "developer",
    "dlc",
    "game",
    "genre",
    "genrefor",
    "made",
    "published",
    "publisher",
})


def _load_dump_data(cur, dump_path: Path):
    loaded_tables: set[str] = set()
    with dump_path.open(encoding="utf-8") as dump:
        for line in dump:
            match = _COPY_FROM_STDIN.match(line.rstrip("\r\n"))
            if not match:
                continue

            table, columns = match.groups()
            if table not in _DUMP_TABLES:
                raise ValueError(f"Unexpected table in dump: {table}")
            if table in loaded_tables:
                raise ValueError(f"Duplicate COPY data for table {table}")

            table_number = len(loaded_tables) + 1
            table_total = len(_DUMP_TABLES)
            print(
                f"Loading table {table_number}/{table_total}: {table}...",
                file=sys.stderr,
                flush=True,
            )
            copy_statement = f"COPY public.{table} ({columns}) FROM STDIN"
            with cur.copy(copy_statement) as copy:
                for data_line in dump:
                    if data_line.rstrip("\r\n") == r"\.":
                        break
                    copy.write(data_line)
                else:
                    raise ValueError(f"Unterminated COPY data for table {table}")
            loaded_tables.add(table)
            print(
                f"Loaded table {table_number}/{table_total}: {table}.",
                file=sys.stderr,
                flush=True,
            )

    missing_tables = _DUMP_TABLES - loaded_tables
    if missing_tables:
        missing_names = ", ".join(sorted(missing_tables))
        raise ValueError(f"Dump is missing data for tables: {missing_names}")


# ---------------------------------------------------------------------------
# Entry point
# ---------------------------------------------------------------------------

def init_database():
    global _mcp_password

    database_params = _database_params()

    print("Initializing database...", file=sys.stderr, flush=True)

    sql_dir = Path(__file__).resolve().parents[1] / "sql"
    dump_path = sql_dir / "dump.sql"
    mcp_password = secrets.token_urlsafe(32)

    print("Connecting to PostgreSQL...", file=sys.stderr, flush=True)
    with psycopg.connect(**database_params) as conn:
        print(
            "Connected. Recreating database tables...",
            file=sys.stderr,
            flush=True,
        )
        with conn.cursor() as cur:
            for sql_file in ("drop_tables.sql", "create_tables.sql"):
                print(f"Running {sql_file}...", file=sys.stderr, flush=True)
                cur.execute((sql_dir / sql_file).read_text(encoding="utf-8"))
            print("Loading data from dump.sql...", file=sys.stderr, flush=True)
            _load_dump_data(cur, dump_path)
            print("Applying table relationships...", file=sys.stderr, flush=True)
            cur.execute((sql_dir / "add_relationships.sql").read_text(encoding="utf-8"))
        print("Configuring MCP database user...", file=sys.stderr, flush=True)
        _configure_mcp_user(conn, database_params["dbname"], mcp_password)
    _mcp_password = mcp_password

    print(
        "Database initialized and loaded from dump.sql.",
        file=sys.stderr,
        flush=True,
    )