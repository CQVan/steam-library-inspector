import pytest

import steam_library_inspector as server


def test_search_games_by_name_uses_ilike_wildcard(fake_query):
    expected = [
        {
            "g_gid": 10,
            "g_name": "Portal 2",
            "g_hoursplayed": 42.5,
            "g_reviewscore": 9,
            "g_lastplayed": "2024-01-01T00:00:00",
            "g_oslist": "windows",
            "g_languages": "English",
        }
    ]
    fake_query.queue(expected)

    result = server.search_games_by_name("Portal")

    assert result == expected
    sql, params = fake_query.last_call
    assert params == ("%Portal%",)
    assert "g_name ILIKE %s" in sql
    assert "ORDER BY g_name" in sql


def test_get_game_info_assembles_related_records(fake_query):
    expected = [
        {
            "g_gid": 10,
            "g_name": "Portal 2",
            "g_hoursplayed": 42.5,
            "g_reviewscore": 9,
            "g_lastplayed": "2024-01-01T00:00:00",
            "g_oslist": "windows",
            "g_languages": "English",
            "genres": ["Puzzle"],
            "developers": ["Valve"],
            "publishers": ["Valve Publishing"],
            "dlcs": [{"dlc_id": 1, "dlc_name": "Peer Review"}],
        },
        {
            "g_gid": 11,
            "g_name": "Portal",
            "g_hoursplayed": 5,
            "g_reviewscore": 8,
            "g_lastplayed": None,
            "g_oslist": "windows",
            "g_languages": "English",
            "genres": ["Action"],
            "developers": ["Valve"],
            "publishers": ["Valve Publishing"],
            "dlcs": [],
        },
    ]

    fake_query.queue(expected)

    result = server.get_game_info("Portal")

    assert result == expected
    assert len(fake_query.calls) == 1
    sql, params = fake_query.last_call
    assert "FROM game g" in sql
    assert "json_agg" in sql
    assert params == ("%Portal%",)


def test_get_game_info_returns_empty_list_when_no_game_matches(fake_query):
    fake_query.queue([])

    assert server.get_game_info("Nonexistent") == []
    assert len(fake_query.calls) == 1


def test_get_game_info_rejects_blank_search(fake_query):
    with pytest.raises(ValueError, match="game must not be empty"):
        server.get_game_info("  ")

    assert fake_query.calls == []


def test_get_game_playtime_returns_matching_games(fake_query):
    expected = [{"g_gid": 10, "g_name": "Portal 2", "g_hoursplayed": 42.5}]
    fake_query.queue(expected)

    result = server.get_game_playtime("Portal")

    assert result == expected
    sql, params = fake_query.last_call
    assert params == ("%Portal%",)
    assert "g_hoursplayed" in sql
    assert "g_name ILIKE %s" in sql


def test_get_last_played_returns_timestamps(fake_query):
    expected = [
        {"g_gid": 10, "g_name": "Portal 2", "g_lastplayed": "2024-01-01T00:00:00"}
    ]
    fake_query.queue(expected)

    result = server.get_last_played("Portal")

    assert result == expected
    sql, params = fake_query.last_call
    assert params == ("%Portal%",)
    assert "g_lastplayed" in sql
    assert "g_name ILIKE %s" in sql
