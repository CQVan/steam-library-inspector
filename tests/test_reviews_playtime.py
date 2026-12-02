import steam_library_inspector as server


def test_get_games_by_review_score_defaults(fake_query):
    expected = [{"g_gid": 1, "g_name": "Portal", "g_reviewscore": 9}]
    fake_query.queue(expected)

    result = server.get_games_by_review_score()

    assert result == expected
    sql, params = fake_query.last_call
    assert params == (1, 9)
    assert "g_reviewscore IS NOT NULL" in sql
    assert "g_reviewscore >= %s" in sql
    assert "g_reviewscore <= %s" in sql
    assert "ORDER BY g_reviewscore DESC, g_name" in sql


def test_get_games_by_review_score_custom_range_and_paging(fake_query):
    fake_query.queue([])

    server.get_games_by_review_score(
        minimum_score=5.5, maximum_score=8.5, limit=10, offset=20
    )

    sql, params = fake_query.last_call
    assert params == (5.5, 8.5)
    assert sql.rstrip().endswith("LIMIT 10 OFFSET 20")


def test_get_unplayed_games_filters_zero_hours(fake_query):
    expected = [{"g_gid": 2, "g_name": "Half-Life", "g_reviewscore": 9}]
    fake_query.queue(expected)

    result = server.get_unplayed_games()

    assert result == expected
    sql, params = fake_query.last_call
    assert "g_hoursplayed = 0" in sql
    assert params is None


def test_get_games_by_playtime_without_maximum(fake_query):
    fake_query.queue([])

    server.get_games_by_playtime(minimum_hours=2.5)

    sql, params = fake_query.last_call
    assert params == (2.5,)
    assert "g_hoursplayed >= %s" in sql
    assert "g_hoursplayed <= %s" not in sql


def test_get_games_by_playtime_with_maximum_and_paging(fake_query):
    fake_query.queue([])

    server.get_games_by_playtime(minimum_hours=2.5, maximum_hours=20, limit=5, offset=1)

    sql, params = fake_query.last_call
    assert params == (2.5, 20)
    assert "g_hoursplayed >= %s" in sql
    assert "g_hoursplayed <= %s" in sql
    assert sql.rstrip().endswith("LIMIT 5 OFFSET 1")


def test_get_games_not_played_since_uses_timestamp_cast(fake_query):
    expected = [{"g_gid": 3, "g_name": "Team Fortress 2"}]
    fake_query.queue(expected)

    result = server.get_games_not_played_since("2024-01-01")

    assert result == expected
    sql, params = fake_query.last_call
    assert params == ("2024-01-01",)
    assert "g_lastplayed IS NULL OR g_lastplayed < %s::timestamp" in sql


def test_get_recently_played_games_excludes_null_last_played(fake_query):
    expected = [{"g_gid": 1, "g_name": "Portal"}]
    fake_query.queue(expected)

    result = server.get_recently_played_games()

    assert result == expected
    sql, params = fake_query.last_call
    assert "g_lastplayed IS NOT NULL" in sql
    assert "ORDER BY g_lastplayed DESC" in sql
    assert params is None


def test_get_most_played_games_orders_by_hours(fake_query):
    expected = [{"g_gid": 1, "g_name": "Portal"}]
    fake_query.queue(expected)

    result = server.get_most_played_games()

    assert result == expected
    sql, params = fake_query.last_call
    assert "ORDER BY g_hoursplayed DESC, g_name" in sql
    assert params is None


def test_get_recently_played_games_applies_offset(fake_query):
    fake_query.queue([])

    server.get_recently_played_games(offset=3)

    sql, _ = fake_query.last_call
    assert sql.rstrip().endswith("OFFSET 3")
    assert "LIMIT" not in sql
