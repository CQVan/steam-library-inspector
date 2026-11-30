import cse412_mcp_server as server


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
    core_rows = [
        {
            "g_gid": 10,
            "g_name": "Portal 2",
            "g_hoursplayed": 42.5,
            "g_reviewscore": 9,
            "g_lastplayed": "2024-01-01T00:00:00",
            "g_oslist": "windows",
            "g_languages": "English",
        },
        {
            "g_gid": 11,
            "g_name": "Portal",
            "g_hoursplayed": 5,
            "g_reviewscore": 8,
            "g_lastplayed": None,
            "g_oslist": "windows",
            "g_languages": "English",
        },
    ]

    def router(sql, params):
        if "FROM game" in sql:
            return core_rows
        if "FROM genre gn" in sql:
            return [{"gn_name": "Puzzle"}] if params == (10,) else [{"gn_name": "Action"}]
        if "JOIN made" in sql:
            return [{"c_name": "Valve"}]
        if "JOIN published" in sql:
            return [{"c_name": "Valve Publishing"}]
        if "FROM dlc" in sql:
            return [{"dlc_id": 1, "dlc_name": "Peer Review"}] if params == (10,) else []
        raise AssertionError(f"Unexpected query: {sql}")

    fake_query.route(router)

    result = server.get_game_info("Portal")

    assert result == [
        {
            **core_rows[0],
            "genres": ["Puzzle"],
            "developers": ["Valve"],
            "publishers": ["Valve Publishing"],
            "dlcs": [{"dlc_id": 1, "dlc_name": "Peer Review"}],
        },
        {
            **core_rows[1],
            "genres": ["Action"],
            "developers": ["Valve"],
            "publishers": ["Valve Publishing"],
            "dlcs": [],
        },
    ]

    assert len(fake_query.calls) == 9
    first_sql, first_params = fake_query.calls[0]
    assert "FROM game" in first_sql
    assert first_params == ("%Portal%",)


def test_get_game_info_returns_empty_list_when_no_game_matches(fake_query):
    def router(sql, params):
        assert "FROM game" in sql
        return []

    fake_query.route(router)

    assert server.get_game_info("Nonexistent") == []
    assert len(fake_query.calls) == 1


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
