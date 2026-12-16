import csv
import random
import statistics
import subprocess
from pathlib import Path

N = 5000
REPEATS = 10

ROOT = Path(__file__).resolve().parent.parent

variants = [
    "bfs_O1_scalar",
    "bfs_levels_scalar",
    "bfs_levels_O1_native_scalar",
    "bfs_levels_O1_native_auto",
    "bfs_levels_O2_native_scalar",
    "bfs_levels_O2_native_auto",
    "bfs_levels_O3_native_scalar",
    "bfs_levels_O3_native_auto",
]

results = {variant: [] for variant in variants}


def run_bfs(variant):
    executable = ROOT / "build" / variant

    process = subprocess.run(
        [str(executable), str(N)],
        capture_output=True,
        text=True,
        check=True
    )

    fields = dict(
        line.split(": ", 1)
        for line in process.stdout.splitlines()
        if ": " in line
    )

    if (
        int(fields["Количество вершин"]) != N
        or int(fields["Посещено вершин"]) != 5000
        or int(fields["Максимальное расстояние"]) != 3
    ):
        raise RuntimeError(
            f"Некорректный результат: {variant}"
        )

    return float(fields["Время обхода"].split()[0])


print("Предварительные запуски...")

for variant in variants:
    run_bfs(variant)

generator = random.Random(42)
raw_data = []

print("\nОсновные измерения:")

for repeat in range(1, REPEATS + 1):
    order = variants.copy()
    generator.shuffle(order)

    print(f"\nПовтор {repeat}/{REPEATS}")

    for variant in order:
        elapsed = run_bfs(variant)

        results[variant].append(elapsed)
        raw_data.append([variant, N, repeat, elapsed])

        print(f"{variant:20s} {elapsed:.9f} с")

results_dir = ROOT / "results"
results_dir.mkdir(exist_ok=True)

with open(
    results_dir / "vectorization_raw.csv",
    "w",
    newline=""
) as file:
    writer = csv.writer(file)
    writer.writerow(["variant", "vertices", "repeat", "time"])
    writer.writerows(raw_data)

baseline = statistics.median(results["bfs_O1_scalar"])

summary = []

for variant in variants:
    times = results[variant]

    mean = statistics.mean(times)
    median = statistics.median(times)
    minimum = min(times)
    maximum = max(times)
    std = statistics.stdev(times)
    speedup = baseline / median

    summary.append([
        variant,
        mean,
        median,
        minimum,
        maximum,
        std,
        speedup
    ])

with open(
    results_dir / "vectorization_summary.csv",
    "w",
    newline=""
) as file:
    writer = csv.writer(file)

    writer.writerow([
        "variant",
        "mean",
        "median",
        "min",
        "max",
        "std",
        "speedup"
    ])

    writer.writerows(summary)

print("\nИтоговые результаты:")
print(f"{'Вариант':20s} {'Среднее, с':>14s} "
      f"{'Медиана, с':>14s} {'Ускорение':>12s}")

for row in summary:
    print(
        f"{row[0]:20s} "
        f"{row[1]:14.9f} "
        f"{row[2]:14.9f} "
        f"{row[6]:12.3f}"
    )

best = min(summary, key=lambda row: row[2])

print(f"\nЛучшая сборка: {best[0]}")
print(f"Медианное время: {best[2]:.9f} с")
print(f"Ускорение: {best[6]:.3f}")