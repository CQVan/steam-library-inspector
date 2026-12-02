from contextlib import nullcontext
from pathlib import Path

import pytest

import steam_library_inspector as server
import steam_library_inspector.db as db
from steam_library_inspector import _apply_limit_offset


@pytest.mark.parametrize(
    ("limit", "offset", "expected"),
    [
        (0, 0, "SELECT 1"),
        (10, 0, "SELECT 1 LIMIT 10"),
        (0, 5, "SELECT 1 OFFSET 5"),
        (10, 5, "SELECT 1 LIMIT 10 OFFSET 5"),
    ],
)
def test_apply_limit_offset(limit, offset, expected):
    assert _apply_limit_offset("SELECT 1", limit, offset) == expected


def test_main_loads_dotenv_before_initializing_database(monkeypatch):
    calls = []
    monkeypatch.setattr(server, "load_dotenv", lambda path: calls.append(("load", path)))
    monkeypatch.setattr(server, "init_database", lambda: calls.append(("init", None)))
    monkeypatch.setattr(server, "run_mcp", lambda: calls.append(("run", None)))

    server.main()

    assert calls == [
        ("load", Path(server.__file__).resolve().parents[2] / ".env"),
        ("init", None),
        ("run", None),
    ]


def test_database_params_include_connection_timeout(monkeypatch):
    for key, value in {
        "DATABASE_HOST": "localhost",
        "DATABASE_PORT": "5432",
        "DATABASE_NAME": "steam",
        "DATABASE_USER": "admin",
        "DATABASE_PASSWORD": "secret",
    }.items():
        monkeypatch.setenv(key, value)

    params = db._database_params()

    assert params["connect_timeout"] == 30


@pytest.mark.parametrize(
    ("protocol", "expected_message"),
    [
        ("http", "Starting server on localhost:8000 using http transport."),
        ("sse", "Starting server on localhost:8000 using sse transport."),
        ("stdio", "Starting server using stdio transport."),
    ],
)
def test_run_mcp_logs_startup_to_stderr_before_running(
    monkeypatch, capsys, protocol, expected_message
):
    monkeypatch.setattr(server, "load_dotenv", lambda path: path)
    monkeypatch.setenv("TRANSPORT_PROTOCOL", protocol)

    expected_kwargs = {
        "http": {"transport": "http", "host": "localhost", "port": 8000},
        "sse": {"transport": "sse", "host": "localhost", "port": 8000},
        "stdio": {},
    }[protocol]

    def fake_run(*args, **kwargs):
        output = capsys.readouterr()
        assert output.out == ""
        assert expected_message in output.err
        assert args == ()
        assert kwargs == expected_kwargs

    monkeypatch.setattr(server.mcp, "run", fake_run)

    server.run_mcp()


class _FakeCopy:
    def __init__(self):
        self.rows = []

    def write(self, data):
        self.rows.append(data)


class _FakeDumpCursor:
    def copy(self, statement):
        assert statement.startswith("COPY public.")
        return nullcontext(_FakeCopy())


def test_load_dump_data_reports_table_progress(tmp_path, capsys):
    tables = sorted(db._DUMP_TABLES)
    dump_path = tmp_path / "dump.sql"
    dump_path.write_text(
        "".join(
            f"COPY public.{table} (id) FROM stdin;\n\\.\n"
            for table in tables
        ),
        encoding="utf-8",
    )

    db._load_dump_data(_FakeDumpCursor(), dump_path)

    progress = capsys.readouterr().err
    table_total = len(tables)
    assert f"Loading table 1/{table_total}: {tables[0]}..." in progress
    assert (
        f"Loaded table {table_total}/{table_total}: {tables[-1]}."
        in progress
    )


class _FakeCursor:
    description = [("first",), ("second",)]

    def __init__(self):
        self.executed: list[tuple[str, object]] = []

    def execute(self, sql, params=None):
        self.executed.append((sql, params))

    def fetchall(self):
        return [(1, "a"), (2, "b")]

    def __enter__(self):
        return self

    def __exit__(self, *exc_info):
        return False


class _FakeConnection:
    def __init__(self, cursor):
        self._cursor = cursor

    def cursor(self):
        return self._cursor

    def __enter__(self):
        return self

    def __exit__(self, *exc_info):
        return False


def test_query_returns_dict_rows_using_mcp_credentials(monkeypatch):
    monkeypatch.setattr(
        server,
        "_database_params",
        lambda: {
            "host": "localhost",
            "port": 5432,
            "dbname": "steam",
            "user": "admin",
            "password": "admin-password",
        },
    )
    monkeypatch.setattr(db, "_mcp_password", "mcp-secret")

    cursor = _FakeCursor()
    connect_kwargs = {}

    def fake_connect(**kwargs):
        connect_kwargs.update(kwargs)
        return _FakeConnection(cursor)

    monkeypatch.setattr(server.psycopg, "connect", fake_connect)

    rows = server._query("SELECT 1, 2", ("param",))

    assert rows == [
        {"first": 1, "second": "a"},
        {"first": 2, "second": "b"},
    ]
    assert cursor.executed == [("SELECT 1, 2", ("param",))]
    assert connect_kwargs["host"] == "localhost"
    assert connect_kwargs["port"] == 5432
    assert connect_kwargs["dbname"] == "steam"
    assert connect_kwargs["user"] == db.MCP_USER == "mcp"
    assert connect_kwargs["password"] == "mcp-secret"
