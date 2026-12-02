from collections.abc import Callable
from pathlib import Path

import pytest
from dotenv import load_dotenv

import steam_library_inspector as server
import steam_library_inspector.db as db

PROJECT_ROOT = Path(__file__).resolve().parents[1]


def pytest_addoption(parser):
    parser.addoption(
        "--wo-db",
        "--without-db",
        action="store_true",
        default=False,
        help=(
            "Run only mocked tests and skip database integration tests. "
            "By default the database configured in .env is reinitialized from "
            "src/sql/dump.sql and integration tests run against it."
        ),
    )


def pytest_configure(config):
    config.addinivalue_line(
        "markers",
        "database: integration test that requires a live PostgreSQL database",
    )


def pytest_collection_modifyitems(config, items):
    if not config.getoption("--wo-db"):
        return

    skip_database = pytest.mark.skip(reason="--wo-db: database tests disabled")
    for item in items:
        if "database" in item.keywords:
            item.add_marker(skip_database)


def pytest_runtest_call(item):
    """Turn a database initialization failure into a failure for every test."""
    error = getattr(item.config, "_database_error", None)
    if error is not None:
        pytest.fail(
            "Database initialization/connection failed in the default mode. "
            "Fix the database configuration or rerun with --wo-db to use mocks. "
            f"Original error: {error}"
        )


class FakeQuery:
    """Stand-in for ``steam_library_inspector._query``.

    Records every ``(sql, params)`` call and either replays queued results or
    delegates to a router function when a test needs to answer several
    different queries (for example ``get_game_info``).
    """

    def __init__(self) -> None:
        self.calls: list[tuple[str, object]] = []
        self._queue: list[list[dict]] = []
        self._router: Callable[[str, object], list[dict]] | None = None

    def queue(self, rows: list[dict]) -> "FakeQuery":
        """Queue the rows returned by the next ``_query`` call."""
        self._queue.append(rows)
        return self

    def route(self, router: Callable[[str, object], list[dict]]) -> "FakeQuery":
        """Answer calls by inspecting the SQL and params instead of a queue."""
        self._router = router
        return self

    def __call__(self, sql: str, params=None) -> list[dict]:
        self.calls.append((sql, params))
        if self._router is not None:
            return self._router(sql, params)
        return self._queue.pop(0) if self._queue else []

    @property
    def last_call(self) -> tuple[str, object]:
        return self.calls[-1]


@pytest.fixture
def fake_query(monkeypatch) -> FakeQuery:
    """Replace the database-backed query helper with an in-memory fake."""
    fake = FakeQuery()
    monkeypatch.setattr(server, "_query", fake)
    return fake


@pytest.fixture(scope="session", autouse=True)
def _database_session(request):
    """Initialize the database once per session unless ``--wo-db`` is passed.

    A failure is stored on the config and surfaced by ``pytest_runtest_call`` so
    every test in the session is reported as failed.
    """
    if request.config.getoption("--wo-db"):
        yield None
        return

    load_dotenv(PROJECT_ROOT / ".env")
    try:
        db.init_database()
    except Exception as exc:  # noqa: BLE001 - surfaced as a test failure
        request.config._database_error = exc
        yield None
        return

    yield None


@pytest.fixture(scope="session")
def database(_database_session):
    """The initialized real database, used by tests marked ``database``."""
    return db
