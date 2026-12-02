from datetime import datetime

import pytest

import steam_library_inspector as server

pytestmark = pytest.mark.database


@pytest.fixture(scope="module", autouse=True)
def _initialized_database(database):
    """Make sure the real database exists before any test in this module."""
    return database


@pytest.fixture(scope="module")
def first_game(database):
    rows = server.execute_sql(
        "SELECT g_gid, g_name FROM game ORDER BY g_name LIMIT 1"
    )
    assert rows, "dataset should contain at least one game"
    return rows[0]


@pytest.fixture(scope="module")
def first_creator(database):
    rows = server.execute_sql("SELECT c_name FROM creator ORDER BY c_name LIMIT 1")
    assert rows, "dataset should contain at least one creator"
    return rows[0]["c_name"]


@pytest.fixture(scope="module")
def first_genre(database):
    rows = server.execute_sql("SELECT gn_name FROM genre ORDER BY gn_name LIMIT 1")
    assert rows, "dataset should contain at least one genre"
    return rows[0]["gn_name"]


def test_get_database_scheme_reads_real_schema(database):
    schema = server.get_database_scheme()

    assert {"game", "creator", "dlc", "genre"} <= set(schema)
    game_columns = {column["column"] for column in schema["game"]}
    assert {
        "g_gid",
        "g_name",
        "g_hoursplayed",
        "g_reviewscore",
        "g_lastplayed",
    } <= game_columns


def test_execute_sql_reads_real_data(database):
    rows = server.execute_sql("SELECT COUNT(*) AS game_count FROM game")

    assert len(rows) == 1
    assert isinstance(rows[0]["game_count"], int)
    assert rows[0]["game_count"] > 0


def test_creator_queries_return_real_games(database, first_creator):
    for tool in (
        server.get_games_by_creator,
        server.get_games_by_developer,
        server.get_games_by_publisher,
    ):
        rows = tool(first_creator, limit=5)

        assert len(rows) <= 5
        for row in rows:
            assert {
                "g_gid",
                "g_name",
                "g_hoursplayed",
                "g_reviewscore",
                "g_lastplayed",
            } <= set(row)


def test_genre_query_returns_real_games(database, first_genre):
    rows = server.get_games_by_genre(first_genre, limit=5)

    assert len(rows) <= 5
    assert len({row["g_gid"] for row in rows}) == len(rows)
    assert all("g_name" in row for row in rows)


def test_review_score_query_respects_bounds(database):
    rows = server.get_games_by_review_score(5, 9, limit=10)

    assert all(5 <= row["g_reviewscore"] <= 9 for row in rows)


def test_unplayed_games_really_have_zero_hours(database):
    rows = server.get_unplayed_games(limit=10)

    assert len(rows) <= server.get_unplayed_game_count()["unplayed_count"]
    for row in rows:
        hours = server._query(
            "SELECT g_hoursplayed FROM game WHERE g_gid = %s", (row["g_gid"],)
        )
        assert hours[0]["g_hoursplayed"] == 0


def test_playtime_query_respects_bounds(database):
    bounded = server.get_games_by_playtime(1, 10, limit=10)
    unbounded = server.get_games_by_playtime(1, limit=10)

    assert all(1 <= row["g_hoursplayed"] <= 10 for row in bounded)
    assert all(row["g_hoursplayed"] >= 1 for row in unbounded)


def test_not_played_since_query_uses_cutoff(database):
    cutoff = datetime(2000, 1, 1)
    rows = server.get_games_not_played_since("2000-01-01", limit=10)

    assert all(
        row["g_lastplayed"] is None or row["g_lastplayed"] < cutoff for row in rows
    )


def test_recently_played_games_are_sorted_and_not_null(database):
    rows = server.get_recently_played_games(limit=10)
    dates = [row["g_lastplayed"] for row in rows]

    assert all(date is not None for date in dates)
    assert dates == sorted(dates, reverse=True)


def test_most_played_games_are_sorted_by_hours(database):
    rows = server.get_most_played_games(limit=10)
    hours = [row["g_hoursplayed"] for row in rows]

    assert hours == sorted(hours, reverse=True)


def test_search_games_by_name_finds_a_real_game(database, first_game):
    rows = server.search_games_by_name(first_game["g_name"], limit=10)

    assert any(row["g_gid"] == first_game["g_gid"] for row in rows)


def test_get_game_info_includes_related_data(database, first_game):
    results = server.get_game_info(first_game["g_name"])
    match = next(
        (row for row in results if row["g_gid"] == first_game["g_gid"]), None
    )

    assert match is not None
    for key in ("genres", "developers", "publishers", "dlcs"):
        assert isinstance(match[key], list)


def test_game_playtime_and_last_played_return_real_rows(database, first_game):
    playtime = server.get_game_playtime(first_game["g_name"])
    last_played = server.get_last_played(first_game["g_name"])

    assert any(row["g_gid"] == first_game["g_gid"] for row in playtime)
    assert any(row["g_gid"] == first_game["g_gid"] for row in last_played)
    assert all("g_hoursplayed" in row for row in playtime)
    assert all("g_lastplayed" in row for row in last_played)


def test_aggregates_match_raw_sql(database):
    assert server.get_game_count() == server.execute_sql(
        "SELECT COUNT(*) AS game_count FROM game"
    )[0]
    assert server.get_unplayed_game_count() == server.execute_sql(
        "SELECT COUNT(*) AS unplayed_count FROM game WHERE g_hoursplayed = 0"
    )[0]
    assert server.get_owned_dlc_count() == server.execute_sql(
        "SELECT COUNT(*) AS dlc_count FROM dlc"
    )[0]
    assert server.get_total_playtime() == server.execute_sql(
        "SELECT ROUND(SUM(g_hoursplayed)::numeric, 2) AS total_hours FROM game"
    )[0]


def test_dlc_queries_return_consistent_data(database):
    with_dlc = server.get_games_with_dlc(limit=10)
    assert all(row["dlc_count"] >= 1 for row in with_dlc)

    without_dlc = server.get_games_without_dlc(limit=10)
    for row in without_dlc:
        count = server._query(
            "SELECT COUNT(*) AS dlc_count FROM dlc WHERE dlc_gid = %s",
            (row["g_gid"],),
        )[0]["dlc_count"]
        assert count == 0

    dlc_game = server.execute_sql(
        """
        SELECT g.g_name AS game_name
        FROM game g
        JOIN dlc d ON g.g_gid = d.dlc_gid
        ORDER BY g.g_name
        LIMIT 1
        """
    )
    if not dlc_game:
        pytest.skip("dataset has no DLC rows")

    dlcs = server.get_dlc_of_games(dlc_game[0]["game_name"])
    assert dlcs
    assert all(row["dlc_id"] is not None for row in dlcs)


def test_limit_and_offset_match_sliced_results(database):
    full = server.get_most_played_games()
    paged = server.get_most_played_games(limit=3, offset=1)

    assert paged == full[1:4]
