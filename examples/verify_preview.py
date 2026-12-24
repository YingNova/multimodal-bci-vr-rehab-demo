"""Run with Python 3.9+ using the standard library only."""
from pathlib import Path
import sqlite3

with sqlite3.connect(':memory:') as db:
    db.executescript(Path(__file__).with_name('preview.sql').read_text('utf-8'))
    result = db.execute('''SELECT game, count(DISTINCT demo_id), count(*),
                           sum(successes), sum(attempts)
                           FROM preview_progress GROUP BY game ORDER BY game''').fetchall()
    assert len(result) == 5
    assert sum(row[1] for row in result) == 8
    assert sum(row[2] for row in result) == 48
    assert db.execute('SELECT count(*) FROM preview_progress WHERE change_pp IS NULL').fetchone()[0] == 8
    for game, examples, rounds, hits, targets in result:
        print(f'{game:8}  {examples} profiles  {rounds:2} sessions  {hits}/{targets} ({100*hits/targets:.1f}%)')
