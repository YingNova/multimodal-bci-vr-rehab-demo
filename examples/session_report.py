"""读取演示 CSV，并用内存 SQLite 汇总各任务的写入记录。"""

import argparse
import csv
from contextlib import closing
from pathlib import Path
import sqlite3

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_CSV = ROOT / "data" / "test-sample-counts.csv"
QUERY = Path(__file__).with_name("summary.sql")
TASKS = {
    "arm": "大臂时钟",
    "forearm": "前臂旋前旋后",
    "hand": "对指康复",
    "brain": "脑机注意力与头动康复",
    "fusion": "多模态融合康复",
}


def read_counts(path):
    with path.open(encoding="utf-8-sig", newline="") as file:
        rows = csv.DictReader(file)
        if rows.fieldnames != ["task", "start_s", "samples"]:
            raise ValueError("CSV 列必须依次为 task、start_s、samples")

        for row in rows:
            try:
                task = row["task"]
                start = int(row["start_s"])
                samples = int(row["samples"])
                if None in row or task not in TASKS or start < 0 or start % 2 or samples < 1:
                    raise ValueError
            except (TypeError, ValueError) as error:
                raise ValueError(
                    f"第 {rows.line_num} 行应包含有效任务、非负偶数秒和正整数记录数"
                ) from error
            yield task, start, samples


def summarize(path):
    with closing(sqlite3.connect(":memory:")) as database:
        database.execute(
            """CREATE TABLE sample_counts (
                task TEXT NOT NULL,
                start_s INTEGER NOT NULL,
                samples INTEGER NOT NULL,
                PRIMARY KEY (task, start_s)
            )"""
        )
        database.executemany(
            "INSERT INTO sample_counts VALUES (?, ?, ?)", read_counts(path)
        )
        return database.execute(QUERY.read_text(encoding="utf-8")).fetchall()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--csv", type=Path, default=DEFAULT_CSV, help="样例 CSV 路径")
    args = parser.parse_args()
    try:
        totals = {task: (windows, samples) for task, windows, samples in summarize(args.csv)}
    except (OSError, ValueError, sqlite3.Error) as error:
        parser.exit(2, f"无法汇总数据。{error}\n")

    print("| 任务 | 有写入的时段数 | 样本记录数 |")
    print("| --- | ---: | ---: |")
    for task, label in TASKS.items():
        windows, samples = totals.get(task, (0, 0))
        print(f"| {label} | {windows} | {samples} |")


if __name__ == "__main__":
    main()
