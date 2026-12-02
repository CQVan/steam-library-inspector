import steam_library_inspector as server


def test_get_database_scheme_groups_columns_by_table(fake_query):
    fake_query.queue(
        [
            {
                "table_name": "game",
                "column_name": "g_gid",
                "data_type": "integer",
                "character_maximum_length": None,
                "is_nullable": "NO",
            },
            {
                "table_name": "game",
                "column_name": "g_name",
                "data_type": "character varying",
                "character_maximum_length": 200,
                "is_nullable": "YES",
            },
            {
                "table_name": "dlc",
                "column_name": "dlc_id",
                "data_type": "integer",
                "character_maximum_length": None,
                "is_nullable": "NO",
            },
        ]
    )

    result = server.get_database_scheme()

    assert result == {
        "game": [
            {
                "column": "g_gid",
                "type": "integer",
                "max_length": None,
                "nullable": "NO",
            },
            {
                "column": "g_name",
                "type": "character varying",
                "max_length": 200,
                "nullable": "YES",
            },
        ],
        "dlc": [
            {
                "column": "dlc_id",
                "type": "integer",
                "max_length": None,
                "nullable": "NO",
            },
        ],
    }
    sql, params = fake_query.last_call
    assert "information_schema.columns" in sql
    assert "table_schema = 'public'" in sql
    assert params is None


def test_execute_sql_passes_query_through(fake_query):
    expected = [{"g_gid": 1, "g_name": "Portal"}]
    fake_query.queue(expected)

    result = server.execute_sql("SELECT g_gid, g_name FROM game")

    assert result == expected
    assert fake_query.calls == [("SELECT g_gid, g_name FROM game", None)]
