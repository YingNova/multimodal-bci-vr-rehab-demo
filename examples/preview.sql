-- SQLite 3.25+ | 8 generated examples and 6 simulated sessions per example.
-- This script uses only connection-local temporary objects.
CREATE TEMP TABLE preview_round (
    demo_id TEXT NOT NULL,
    game TEXT NOT NULL CHECK(game IN ('arm','forearm','hand','brain','fusion')),
    round_no INTEGER NOT NULL CHECK(round_no BETWEEN 1 AND 6),
    successes INTEGER NOT NULL CHECK(successes BETWEEN 0 AND attempts),
    attempts INTEGER NOT NULL CHECK(attempts > 0),
    PRIMARY KEY(demo_id, game, round_no)
) WITHOUT ROWID;

INSERT INTO preview_round VALUES
  ('DEMO-01', 'arm', 1, 5, 12),
  ('DEMO-01', 'arm', 2, 6, 12),
  ('DEMO-01', 'arm', 3, 7, 12),
  ('DEMO-01', 'arm', 4, 8, 12),
  ('DEMO-01', 'arm', 5, 8, 12),
  ('DEMO-01', 'arm', 6, 10, 12),
  ('DEMO-02', 'forearm', 1, 11, 20),
  ('DEMO-02', 'forearm', 2, 10, 20),
  ('DEMO-02', 'forearm', 3, 14, 20),
  ('DEMO-02', 'forearm', 4, 13, 20),
  ('DEMO-02', 'forearm', 5, 16, 20),
  ('DEMO-02', 'forearm', 6, 16, 20),
  ('DEMO-03', 'hand', 1, 7, 12),
  ('DEMO-03', 'hand', 2, 6, 12),
  ('DEMO-03', 'hand', 3, 9, 12),
  ('DEMO-03', 'hand', 4, 8, 12),
  ('DEMO-03', 'hand', 5, 11, 12),
  ('DEMO-03', 'hand', 6, 9, 12),
  ('DEMO-04', 'brain', 1, 5, 10),
  ('DEMO-04', 'brain', 2, 5, 10),
  ('DEMO-04', 'brain', 3, 6, 10),
  ('DEMO-04', 'brain', 4, 6, 10),
  ('DEMO-04', 'brain', 5, 8, 10),
  ('DEMO-04', 'brain', 6, 7, 10),
  ('DEMO-05', 'fusion', 1, 2, 4),
  ('DEMO-05', 'fusion', 2, 2, 4),
  ('DEMO-05', 'fusion', 3, 2, 4),
  ('DEMO-05', 'fusion', 4, 3, 4),
  ('DEMO-05', 'fusion', 5, 3, 4),
  ('DEMO-05', 'fusion', 6, 3, 4),
  ('DEMO-06', 'arm', 1, 5, 12),
  ('DEMO-06', 'arm', 2, 8, 12),
  ('DEMO-06', 'arm', 3, 7, 12),
  ('DEMO-06', 'arm', 4, 10, 12),
  ('DEMO-06', 'arm', 5, 8, 12),
  ('DEMO-06', 'arm', 6, 11, 12),
  ('DEMO-07', 'forearm', 1, 8, 20),
  ('DEMO-07', 'forearm', 2, 11, 20),
  ('DEMO-07', 'forearm', 3, 11, 20),
  ('DEMO-07', 'forearm', 4, 14, 20),
  ('DEMO-07', 'forearm', 5, 13, 20),
  ('DEMO-07', 'forearm', 6, 17, 20),
  ('DEMO-08', 'hand', 1, 7, 12),
  ('DEMO-08', 'hand', 2, 6, 12),
  ('DEMO-08', 'hand', 3, 8, 12),
  ('DEMO-08', 'hand', 4, 8, 12),
  ('DEMO-08', 'hand', 5, 9, 12),
  ('DEMO-08', 'hand', 6, 10, 12);

-- Compare like-for-like rounds. A first round has no previous value.
CREATE TEMP VIEW preview_progress AS
WITH series AS (
    SELECT *, 100.0 * successes / attempts AS hit_rate
    FROM preview_round
)
SELECT demo_id, game, round_no, successes, attempts,
       round(hit_rate, 1) AS hit_pct,
       round(hit_rate - lag(hit_rate) OVER (
           PARTITION BY demo_id, game ORDER BY round_no
       ), 1) AS change_pp
FROM series;

-- Show results in percentage points only within each task.
SELECT * FROM preview_progress ORDER BY demo_id, round_no;

-- Weighted success rate per game.
SELECT game, count(DISTINCT demo_id) AS examples, count(*) AS rounds,
       sum(successes) AS hits, sum(attempts) AS targets,
       round(100.0 * sum(successes) / sum(attempts), 1) AS hit_pct
FROM preview_round GROUP BY game ORDER BY game;
