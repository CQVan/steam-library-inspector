import pytest

import cse412_mcp_server as server
import cse412_mcp_server.db as db
from cse412_mcp_server import _apply_limit_offset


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
