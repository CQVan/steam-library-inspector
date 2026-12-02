import pytest

import steam_library_inspector as server


@pytest.mark.parametrize(
    ("tool", "sql_fragment", "key", "fallback"),
    [
        (
            server.get_total_playtime,
            "SUM(g_hoursplayed)",
            "total_hours",
            {"total_hours": 0},
        ),
        (server.get_game_count, "COUNT(*)", "game_count", {"game_count": 0}),
        (
            server.get_unplayed_game_count,
            "g_hoursplayed = 0",
            "unplayed_count",
            {"unplayed_count": 0},
        ),
        (
            server.get_owned_dlc_count,
            "FROM dlc",
            "dlc_count",
            {"dlc_count": 0},
        ),
    ],
)
def test_aggregate_tools_return_first_row(fake_query, tool, sql_fragment, key, fallback):
    fake_query.queue([{key: 42}])

    assert tool() == {key: 42}
    sql, params = fake_query.last_call
    assert sql_fragment in sql
    assert params is None


@pytest.mark.parametrize(
    ("tool", "fallback"),
    [
        (server.get_total_playtime, {"total_hours": 0}),
        (server.get_game_count, {"game_count": 0}),
        (server.get_unplayed_game_count, {"unplayed_count": 0}),
        (server.get_owned_dlc_count, {"dlc_count": 0}),
    ],
)
def test_aggregate_tools_fall_back_when_no_rows(fake_query, tool, fallback):
    fake_query.queue([])

    assert tool() == fallback


def test_get_dlc_of_games_filters_by_game_name(fake_query):
    expected = [
        {
            "dlc_id": 1,
            "dlc_name": "Peer Review",
            "g_gid": 10,
            "game_name": "Portal 2",
        }
    ]
    fake_query.queue(expected)

    result = server.get_dlc_of_games("Portal")

    assert result == expected
    sql, params = fake_query.last_call
    assert params == ("%Portal%",)
    assert "JOIN game g ON d.dlc_gid = g.g_gid" in sql
    assert "g.g_name ILIKE %s" in sql


def test_get_games_with_dlc_counts_dlc(fake_query):
    expected = [
        {
            "g_gid": 10,
            "g_name": "Portal 2",
            "g_hoursplayed": 42.5,
            "g_reviewscore": 9,
            "dlc_count": 2,
        }
    ]
    fake_query.queue(expected)

    result = server.get_games_with_dlc()

    assert result == expected
    sql, params = fake_query.last_call
    assert "JOIN dlc d ON g.g_gid = d.dlc_gid" in sql
    assert "COUNT(d.dlc_id) AS dlc_count" in sql
    assert "GROUP BY" in sql
    assert params is None


def test_get_games_without_dlc_uses_not_exists(fake_query):
    expected = [{"g_gid": 11, "g_name": "Portal", "g_hoursplayed": 5}]
    fake_query.queue(expected)

    result = server.get_games_without_dlc()

    assert result == expected
    sql, params = fake_query.last_call
    assert "NOT EXISTS" in sql
    assert "SELECT 1 FROM dlc d WHERE d.dlc_gid = g.g_gid" in sql
    assert params is None


def test_get_games_with_dlc_applies_limit(fake_query):
    fake_query.queue([])

    server.get_games_with_dlc(limit=3)

    sql, _ = fake_query.last_call
    assert sql.rstrip().endswith("LIMIT 3")
