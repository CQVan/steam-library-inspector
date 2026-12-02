import os
import sys
from pathlib import Path

import psycopg
from fastmcp import FastMCP
from dotenv import load_dotenv

from steam_library_inspector.db import init_database, _database_params

mcp = FastMCP("Steam Library Inspector")


# ---------------------------------------------------------------------------
# Helper: run a read-only query via the mcp user and return rows as dicts
# ---------------------------------------------------------------------------

def _query(sql: str, params=None) -> list[dict]:
    """Execute a SELECT query as the read-only MCP user and return rows as dicts."""
    import steam_library_inspector.db as _db

    db_params = _database_params()
    db_params["user"] = _db.MCP_USER
    db_params["password"] = _db._mcp_password

    with psycopg.connect(**db_params) as conn:
        with conn.cursor() as cur:
            cur.execute(sql, params)
            cols = [desc[0] for desc in cur.description]
            return [dict(zip(cols, row)) for row in cur.fetchall()]


def _apply_limit_offset(sql: str, limit: int, offset: int) -> str:
    """Append LIMIT / OFFSET clauses when non-zero."""
    if limit > 0:
        sql += f" LIMIT {limit}"
    if offset > 0:
        sql += f" OFFSET {offset}"
    return sql


# ---------------------------------------------------------------------------
# Schema introspection
# ---------------------------------------------------------------------------

@mcp.tool
def get_database_scheme():
    """Return the names, columns, and data types of every table in the database."""
    rows = _query("""
        SELECT
            table_name,
            column_name,
            data_type,
            character_maximum_length,
            is_nullable
        FROM information_schema.columns
        WHERE table_schema = 'public'
        ORDER BY table_name, ordinal_position
    """)
    # Group by table for readability
    tables: dict[str, list] = {}
    for row in rows:
        tbl = row["table_name"]
        tables.setdefault(tbl, []).append({
            "column": row["column_name"],
            "type": row["data_type"],
            "max_length": row["character_maximum_length"],
            "nullable": row["is_nullable"],
        })
    return tables


# ---------------------------------------------------------------------------
# Raw SQL execution (write-protected: mcp user has SELECT only)
# ---------------------------------------------------------------------------

@mcp.tool
def execute_sql(query: str):
    """Execute an arbitrary SQL query and return all rows as a list of dicts.

    The database user has SELECT-only access, so only read queries are permitted.
    """
    return _query(query)


# ---------------------------------------------------------------------------
# Creator / developer / publisher queries
# ---------------------------------------------------------------------------

@mcp.tool
def get_games_by_creator(
    creator: str,
    limit: int = 0,
    offset: int = 0
):
    """Return games associated with a creator (developer OR publisher) by name (case-insensitive, partial match)."""
    sql = """
        SELECT DISTINCT g.g_gid, g.g_name, g.g_hoursplayed, g.g_reviewscore, g.g_lastplayed
        FROM game g
        JOIN made m ON g.g_gid = m.m_gid
        JOIN creator c ON m.m_cid = c.c_cid
        WHERE c.c_name ILIKE %s
        UNION
        SELECT DISTINCT g.g_gid, g.g_name, g.g_hoursplayed, g.g_reviewscore, g.g_lastplayed
        FROM game g
        JOIN published pb ON g.g_gid = pb.pb_gid
        JOIN creator c ON pb.pb_cid = c.c_cid
        WHERE c.c_name ILIKE %s
        ORDER BY g_name
    """
    sql = _apply_limit_offset(sql, limit, offset)
    return _query(sql, (f"%{creator}%", f"%{creator}%"))


@mcp.tool
def get_games_by_developer(
    developer: str,
    limit: int = 0,
    offset: int = 0
):
    """Return games developed by a studio whose name contains *developer* (case-insensitive)."""
    sql = """
        SELECT g.g_gid, g.g_name, g.g_hoursplayed, g.g_reviewscore, g.g_lastplayed
        FROM game g
        JOIN made m ON g.g_gid = m.m_gid
        JOIN creator c ON m.m_cid = c.c_cid
        WHERE c.c_name ILIKE %s
        ORDER BY g.g_name
    """
    sql = _apply_limit_offset(sql, limit, offset)
    return _query(sql, (f"%{developer}%",))


@mcp.tool
def get_games_by_publisher(
    publisher: str,
    limit: int = 0,
    offset: int = 0
):
    """Return games published by a studio whose name contains *publisher* (case-insensitive)."""
    sql = """
        SELECT g.g_gid, g.g_name, g.g_hoursplayed, g.g_reviewscore, g.g_lastplayed
        FROM game g
        JOIN published pb ON g.g_gid = pb.pb_gid
        JOIN creator c ON pb.pb_cid = c.c_cid
        WHERE c.c_name ILIKE %s
        ORDER BY g.g_name
    """
    sql = _apply_limit_offset(sql, limit, offset)
    return _query(sql, (f"%{publisher}%",))


# ---------------------------------------------------------------------------
# Genre queries
# ---------------------------------------------------------------------------

@mcp.tool
def get_games_by_genre(
    genre: str,
    limit: int = 0,
    offset: int = 0
):
    """Return games that belong to a genre matching *genre* (case-insensitive, partial match)."""
    sql = """
        SELECT DISTINCT g.g_gid, g.g_name, g.g_hoursplayed, g.g_reviewscore, g.g_lastplayed
        FROM game g
        JOIN genrefor gf ON g.g_gid = gf.gf_gid
        JOIN genre gn ON gf.gf_id = gn.gn_id
        WHERE gn.gn_name ILIKE %s
        ORDER BY g.g_name
    """
    sql = _apply_limit_offset(sql, limit, offset)
    return _query(sql, (f"%{genre}%",))


# -----------------------------------------------------------------------get_game_info----
# Review score queries
# ---------------------------------------------------------------------------

@mcp.tool
def get_games_by_review_score(
    minimum_score: float = 1,
    maximum_score: float = 9,
    limit: int = 0,
    offset: int = 0
):
    """Return games whose Steam review score (1–9 scale) falls within [minimum_score, maximum_score].

    Steam review scores:
      1 = Overwhelmingly Negative, 3 = Mostly Negative, 5 = Mixed,
      7 = Mostly Positive, 8 = Very Positive, 9 = Overwhelmingly Positive.
    """
    sql = """
        SELECT g_gid, g_name, g_reviewscore, g_hoursplayed, g_lastplayed
        FROM game
        WHERE g_reviewscore IS NOT NULL
          AND g_reviewscore >= %s
          AND g_reviewscore <= %s
        ORDER BY g_reviewscore DESC, g_name
    """
    sql = _apply_limit_offset(sql, limit, offset)
    return _query(sql, (minimum_score, maximum_score))


# ---------------------------------------------------------------------------
# Playtime queries
# ---------------------------------------------------------------------------

@mcp.tool
def get_unplayed_games(
    limit: int = 0,
    offset: int = 0
):
    """Return games that have never been played (0 hours played)."""
    sql = """
        SELECT g_gid, g_name, g_reviewscore
        FROM game
        WHERE g_hoursplayed = 0
        ORDER BY g_name
    """
    sql = _apply_limit_offset(sql, limit, offset)
    return _query(sql)


@mcp.tool
def get_games_by_playtime(
    minimum_hours: float = 0,
    maximum_hours: float | None = None,
    limit: int = 0,
    offset: int = 0
):
    """Return games with playtime between minimum_hours and maximum_hours (inclusive).

    Leave maximum_hours as None for no upper bound.
    """
    if maximum_hours is None:
        sql = """
            SELECT g_gid, g_name, g_hoursplayed, g_lastplayed
            FROM game
            WHERE g_hoursplayed >= %s
            ORDER BY g_hoursplayed DESC, g_name
        """
        sql = _apply_limit_offset(sql, limit, offset)
        return _query(sql, (minimum_hours,))
    else:
        sql = """
            SELECT g_gid, g_name, g_hoursplayed, g_lastplayed
            FROM game
            WHERE g_hoursplayed >= %s AND g_hoursplayed <= %s
            ORDER BY g_hoursplayed DESC, g_name
        """
        sql = _apply_limit_offset(sql, limit, offset)
        return _query(sql, (minimum_hours, maximum_hours))


@mcp.tool
def get_games_not_played_since(
    date: str,
    limit: int = 0,
    offset: int = 0
):
    """Return games that were last played before *date* (ISO 8601, e.g. '2024-01-01'), or never played."""
    sql = """
        SELECT g_gid, g_name, g_hoursplayed, g_lastplayed
        FROM game
        WHERE g_lastplayed IS NULL OR g_lastplayed < %s::timestamp
        ORDER BY g_lastplayed ASC NULLS FIRST, g_name
    """
    sql = _apply_limit_offset(sql, limit, offset)
    return _query(sql, (date,))


@mcp.tool
def get_recently_played_games(
    limit: int = 0,
    offset: int = 0
):
    """Return games ordered by most recently played first (NULL last-played games are excluded)."""
    sql = """
        SELECT g_gid, g_name, g_hoursplayed, g_lastplayed
        FROM game
        WHERE g_lastplayed IS NOT NULL
        ORDER BY g_lastplayed DESC
    """
    sql = _apply_limit_offset(sql, limit, offset)
    return _query(sql)


@mcp.tool
def get_most_played_games(
    limit: int = 0,
    offset: int = 0
):
    """Return games ordered by total hours played (descending)."""
    sql = """
        SELECT g_gid, g_name, g_hoursplayed, g_lastplayed
        FROM game
        ORDER BY g_hoursplayed DESC, g_name
    """
    sql = _apply_limit_offset(sql, limit, offset)
    return _query(sql)


# ---------------------------------------------------------------------------
# Search / info
# ---------------------------------------------------------------------------

@mcp.tool
def search_games_by_name(
    name: str,
    limit: int = 0,
    offset: int = 0
):
    """Search for games whose name contains *name* (case-insensitive, partial match)."""
    sql = """
        SELECT g_gid, g_name, g_hoursplayed, g_reviewscore, g_lastplayed, g_oslist, g_languages
        FROM game
        WHERE g_name ILIKE %s
        ORDER BY g_name
    """
    sql = _apply_limit_offset(sql, limit, offset)
    return _query(sql, (f"%{name}%",))


@mcp.tool
def get_game_info(game: str):
    """Return full details for a game whose name contains *game* (case-insensitive).

    Includes genres, developers, and publishers.
    """
    game = game.strip()
    if not game:
        raise ValueError("game must not be empty")

    return _query("""
        SELECT
            g.g_gid,
            g.g_name,
            g.g_hoursplayed,
            g.g_reviewscore,
            g.g_lastplayed,
            g.g_oslist,
            g.g_languages,
            ARRAY(
                SELECT gn.gn_name
                FROM genre gn
                JOIN genrefor gf ON gn.gn_id = gf.gf_id
                WHERE gf.gf_gid = g.g_gid
            ) AS genres,
            ARRAY(
                SELECT c.c_name
                FROM creator c
                JOIN made m ON c.c_cid = m.m_cid
                WHERE m.m_gid = g.g_gid
            ) AS developers,
            ARRAY(
                SELECT c.c_name
                FROM creator c
                JOIN published pb ON c.c_cid = pb.pb_cid
                WHERE pb.pb_gid = g.g_gid
            ) AS publishers,
            COALESCE(
                (
                    SELECT json_agg(
                        json_build_object('dlc_id', d.dlc_id, 'dlc_name', d.dlc_name)
                        ORDER BY d.dlc_name
                    )
                    FROM dlc d
                    WHERE d.dlc_gid = g.g_gid
                ),
                '[]'::json
            ) AS dlcs
        FROM game g
        WHERE g.g_name ILIKE %s
        ORDER BY g.g_name
    """, (f"%{game}%",))


@mcp.tool
def get_game_playtime(game: str):
    """Return the total hours played for a game matching *game* (case-insensitive, partial match)."""
    return _query("""
        SELECT g_gid, g_name, g_hoursplayed
        FROM game
        WHERE g_name ILIKE %s
        ORDER BY g_name
    """, (f"%{game}%",))


@mcp.tool
def get_last_played(game: str):
    """Return the last-played timestamp for a game matching *game* (case-insensitive, partial match)."""
    return _query("""
        SELECT g_gid, g_name, g_lastplayed
        FROM game
        WHERE g_name ILIKE %s
        ORDER BY g_name
    """, (f"%{game}%",))


# ---------------------------------------------------------------------------
# Aggregate / count queries
# ---------------------------------------------------------------------------

@mcp.tool
def get_total_playtime():
    """Return the total hours played across all owned games."""
    rows = _query("SELECT ROUND(SUM(g_hoursplayed)::numeric, 2) AS total_hours FROM game")
    return rows[0] if rows else {"total_hours": 0}


@mcp.tool
def get_game_count():
    """Return the total number of owned games."""
    rows = _query("SELECT COUNT(*) AS game_count FROM game")
    return rows[0] if rows else {"game_count": 0}


@mcp.tool
def get_unplayed_game_count():
    """Return the number of owned games that have never been played."""
    rows = _query("SELECT COUNT(*) AS unplayed_count FROM game WHERE g_hoursplayed = 0")
    return rows[0] if rows else {"unplayed_count": 0}


@mcp.tool
def get_owned_dlc_count():
    """Return the total number of DLC entries in the database."""
    rows = _query("SELECT COUNT(*) AS dlc_count FROM dlc")
    return rows[0] if rows else {"dlc_count": 0}


# ---------------------------------------------------------------------------
# DLC queries
# ---------------------------------------------------------------------------

@mcp.tool
def get_dlc_of_games(
    game: str,
    limit: int = 0,
    offset: int = 0
):
    """Return all DLC belonging to games whose name contains *game* (case-insensitive)."""
    sql = """
        SELECT d.dlc_id, d.dlc_name, g.g_gid, g.g_name AS game_name
        FROM dlc d
        JOIN game g ON d.dlc_gid = g.g_gid
        WHERE g.g_name ILIKE %s
        ORDER BY g.g_name, d.dlc_name
    """
    sql = _apply_limit_offset(sql, limit, offset)
    return _query(sql, (f"%{game}%",))


@mcp.tool
def get_games_with_dlc(
    limit: int = 0,
    offset: int = 0
):
    """Return games that have at least one DLC entry in the database."""
    sql = """
        SELECT DISTINCT g.g_gid, g.g_name, g.g_hoursplayed, g.g_reviewscore,
               COUNT(d.dlc_id) AS dlc_count
        FROM game g
        JOIN dlc d ON g.g_gid = d.dlc_gid
        GROUP BY g.g_gid, g.g_name, g.g_hoursplayed, g.g_reviewscore
        ORDER BY dlc_count DESC, g.g_name
    """
    sql = _apply_limit_offset(sql, limit, offset)
    return _query(sql)


@mcp.tool
def get_games_without_dlc(
    limit: int = 0,
    offset: int = 0
):
    """Return games that have no DLC entries in the database."""
    sql = """
        SELECT g.g_gid, g.g_name, g.g_hoursplayed, g.g_reviewscore
        FROM game g
        WHERE NOT EXISTS (
            SELECT 1 FROM dlc d WHERE d.dlc_gid = g.g_gid
        )
        ORDER BY g.g_name
    """
    sql = _apply_limit_offset(sql, limit, offset)
    return _query(sql)


def run_mcp():
    project_root = Path(__file__).resolve().parents[2]
    load_dotenv(project_root / ".env")

    match os.getenv("TRANSPORT_PROTOCOL", "http"):
        case "http":
            host = os.getenv("HTTP_HOST", "localhost")
            port = int(os.getenv("HTTP_PORT", "8000"))
            print(
                f"Starting server on {host}:{port} using http transport.",
                file=sys.stderr,
                flush=True,
            )
            mcp.run(transport="http", host=host, port=port)
        case "sse":
            host = os.getenv("SSE_HOST", "localhost")
            port = int(os.getenv("SSE_PORT", "8000"))
            print(
                f"Starting server on {host}:{port} using sse transport.",
                file=sys.stderr,
                flush=True,
            )
            mcp.run(transport="sse", host=host, port=port)
        case "stdio":
            print("Starting server using stdio transport.", file=sys.stderr, flush=True)
            mcp.run()
        case protocol:
            raise ValueError(
                f"Unsupported transport protocol {protocol!r}. "
                "Expected 'http', 'sse', or 'stdio'."
            )


def main():
    project_root = Path(__file__).resolve().parents[2]
    load_dotenv(project_root / ".env")

    init_database()

    run_mcp()


if __name__ == "__main__":
    main()
