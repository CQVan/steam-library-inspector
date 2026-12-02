import pytest

import steam_library_inspector as server

GAME_ROWS = [
    {
        "g_gid": 10,
        "g_name": "Portal 2",
        "g_hoursplayed": 42.5,
        "g_reviewscore": 9,
        "g_lastplayed": "2024-01-01T00:00:00",
    }
]


def test_get_games_by_creator_queries_developers_and_publishers(fake_query):
    fake_query.queue(GAME_ROWS)

    result = server.get_games_by_creator("Valve")

    assert result == GAME_ROWS
    sql, params = fake_query.last_call
    assert params == ("%Valve%", "%Valve%")
    assert "JOIN made" in sql
    assert "JOIN published" in sql
    assert "UNION" in sql
    assert sql.count("c.c_name ILIKE %s") == 2


@pytest.mark.parametrize(
    ("tool", "join"),
    [
        (server.get_games_by_developer, "JOIN made"),
        (server.get_games_by_publisher, "JOIN published"),
    ],
)
def test_get_games_by_developer_and_publisher(fake_query, tool, join):
    fake_query.queue(GAME_ROWS)

    result = tool("Valve")

    assert result == GAME_ROWS
    sql, params = fake_query.last_call
    assert params == ("%Valve%",)
    assert join in sql
    assert "c.c_name ILIKE %s" in sql


def test_get_games_by_genre_joins_genre_tables(fake_query):
    fake_query.queue(GAME_ROWS)

    result = server.get_games_by_genre("Action")

    assert result == GAME_ROWS
    sql, params = fake_query.last_call
    assert params == ("%Action%",)
    assert "SELECT DISTINCT g.g_gid" in sql
    assert "JOIN genrefor gf ON g.g_gid = gf.gf_gid" in sql
    assert "JOIN genre gn ON gf.gf_id = gn.gn_id" in sql
    assert "gn.gn_name ILIKE %s" in sql


def test_get_games_by_developer_applies_limit_and_offset(fake_query):
    fake_query.queue([])

    server.get_games_by_developer("Valve", limit=5, offset=10)

    sql, _ = fake_query.last_call
    assert sql.rstrip().endswith("LIMIT 5 OFFSET 10")
