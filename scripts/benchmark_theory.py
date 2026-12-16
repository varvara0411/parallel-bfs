import csv
import os
import random
import statistics
import subprocess

from pathlib import Path


SIZES = [5000, 10000]
REPEATS = 10

VARIANTS = {
    "scalar": "bfs_profile_scalar",
    "simd": "bfs_profile_simd"
}

env = os.environ.copy()

env.update({
    "OMP_NUM_THREADS": "1",
    "OMP_DYNAMIC": "FALSE",
    "OMP_PLACES": "cores",
    "OMP_PROC_BIND": "spread",
    "OMP_WAIT_POLICY": "PASSIVE",
    "OMP_DISPLAY_ENV": "FALSE"
})

Path("results").mkdir(exist_ok=True)


def measure(variant, n):
    output = subprocess.check_output(
        [f"./build/{VARIANTS[variant]}", str(n)],
        env=env,
        text=True
    )

    values = {}

    for line in output.splitlines():
        if ":" in line:
            key, value = line.split(":", 1)
            values[key.strip()] = value.strip()

    total = float(values["Время обхода"].split()[0])
    kernel = float(
        values["Время объединения строк"].split()[0]
    )

    if int(values["Количество потоков"]) != 1:
        raise RuntimeError("Ожидался один поток")

    if int(values["Посещено вершин"]) != n:
        raise RuntimeError("Некорректный результат BFS")

    if not 0 < kernel <= total:
        raise RuntimeError("Некорректное измерение времени")

    serial = total - kernel
    alpha = serial / total

    return total, kernel, serial, alpha


configs = [
    (n, variant)
    for n in SIZES
    for variant in VARIANTS
]

raw = []

rng = random.Random(42)

print("Предварительные запуски...")

for n, variant in configs:
    measure(variant, n)

for repeat in range(1, REPEATS + 1):
    print(f"\nПовтор {repeat}/{REPEATS}")

    order = configs.copy()
    rng.shuffle(order)

    for n, variant in order:
        total, kernel, serial, alpha = measure(variant, n)

        raw.append({
            "vertices": n,
            "variant": variant,
            "repeat": repeat,
            "total_time": total,
            "kernel_time": kernel,
            "serial_time": serial,
            "alpha": alpha
        })

        print(
            f"n={n}, {variant:6s}: "
            f"T={total:.9f}, "
            f"alpha={alpha:.6f}"
        )


with open(
    "results/theory_raw.csv",
    "w",
    newline=""
) as file:
    writer = csv.DictWriter(file, fieldnames=raw[0].keys())
    writer.writeheader()
    writer.writerows(raw)


with open("results/final_summary.csv") as file:
    experimental = list(csv.DictReader(file))


summary = []

for n, variant in configs:
    group = [
        row for row in raw
        if row["vertices"] == n
        and row["variant"] == variant
    ]

    alpha = statistics.median(
        row["alpha"] for row in group
    )

    print(f"\n=== {n} вершин, {variant} ===")
    print(f"Доля последовательных вычислений: {alpha:.6f}")
    print(f"Доля параллельных вычислений: {1-alpha:.6f}")

    for p in range(1, 9):
        r_theory = 1 / (alpha + (1 - alpha) / p)
        e_theory = r_theory / p

        actual = next(
            row for row in experimental
            if int(row["vertices"]) == n
            and row["variant"] == f"bfs_parallel_{variant}"
            and int(row["threads"]) == p
        )

        r_actual = float(actual["thread_speedup"])
        e_actual = float(actual["efficiency"])

        summary.append({
            "vertices": n,
            "variant": variant,
            "threads": p,
            "alpha": alpha,
            "speedup_theory": r_theory,
            "speedup_actual": r_actual,
            "efficiency_theory": e_theory,
            "efficiency_actual": e_actual
        })

        print(
            f"p={p}: "
            f"Rтеор={r_theory:.3f}, "
            f"Rэксп={r_actual:.3f}, "
            f"Eтеор={e_theory:.3f}, "
            f"Eэксп={e_actual:.3f}"
        )


with open(
    "results/theory_summary.csv",
    "w",
    newline=""
) as file:
    writer = csv.DictWriter(
        file,
        fieldnames=summary[0].keys()
    )

    writer.writeheader()
    writer.writerows(summary)