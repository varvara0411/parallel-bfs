import csv
import os
import random
import statistics
import subprocess
from pathlib import Path

SIZES = [5000, 10000]
REPEATS = 10

ROOT = Path(__file__).resolve().parent.parent

sequential = [
    "bfs_O0",
    "bfs_O1",
    "bfs_O1_scalar",
    "bfs_levels_scalar",
    "bfs_levels_auto_512",
    "bfs_levels_simd_512",
    "bfs_aligned",
    "bfs_aligned_clause",
]

parallel = [
    "bfs_parallel_scalar",
    "bfs_parallel_simd",
]

configurations = [
    (variant, 1)
    for variant in sequential
]

configurations += [
    (variant, threads)
    for variant in parallel
    for threads in range(1, 9)
]

environment = os.environ.copy()

environment.update({
    "OMP_DYNAMIC": "FALSE",
    "OMP_PLACES": "cores",
    "OMP_PROC_BIND": "spread",
    "OMP_WAIT_POLICY": "PASSIVE",
    "OMP_DISPLAY_ENV": "FALSE",
})


def run_bfs(variant, n, threads, expected=None):
    executable = ROOT / "build" / variant

    env = environment.copy()
    env["OMP_NUM_THREADS"] = str(threads)

    process = subprocess.run(
        [str(executable), str(n)],
        capture_output=True,
        text=True,
        check=True,
        env=env
    )

    fields = dict(
        line.split(": ", 1)
        for line in process.stdout.splitlines()
        if ": " in line
    )

    if int(fields["Количество вершин"]) != n:
        raise RuntimeError("Некорректный размер графа")

    visited = int(fields["Посещено вершин"])
    max_distance = int(fields["Максимальное расстояние"])

    if expected is not None:
        if (visited, max_distance) != expected:
            raise RuntimeError(
                f"Некорректный результат: {variant}"
            )

    if variant in parallel:
        actual_threads = int(fields["Количество потоков"])

        if actual_threads != threads:
            raise RuntimeError(
                f"Запрошено {threads} потоков, "
                f"получено {actual_threads}"
            )

    if "Выравнивание всех строк" in fields:
        if fields["Выравнивание всех строк"] != "Да":
            raise RuntimeError("Нарушено выравнивание")

    elapsed = float(fields["Время обхода"].split()[0])

    return elapsed, visited, max_distance


results_dir = ROOT / "results"
results_dir.mkdir(exist_ok=True)

generator = random.Random(42)
results = {}

with open(
    results_dir / "final_raw.csv",
    "w",
    newline=""
) as file:
    writer = csv.writer(file)

    writer.writerow([
        "vertices",
        "variant",
        "threads",
        "repeat",
        "time",
        "visited",
        "max_distance"
    ])

    for n in SIZES:
        print(f"\n=== Граф: {n} вершин ===")

        _, visited, max_distance = run_bfs(
            "bfs_O1", n, 1
        )

        expected = (visited, max_distance)

        print(
            f"Эталон: посещено {visited}, "
            f"максимальное расстояние {max_distance}"
        )

        print("Предварительные запуски...")

        for variant, threads in configurations:
            run_bfs(variant, n, threads, expected)
            results[(n, variant, threads)] = []

        for repeat in range(1, REPEATS + 1):
            order = configurations.copy()
            generator.shuffle(order)

            print(f"\nПовтор {repeat}/{REPEATS}")

            for variant, threads in order:
                elapsed, visited, max_distance = run_bfs(
                    variant, n, threads, expected
                )

                results[(n, variant, threads)].append(
                    elapsed
                )

                writer.writerow([
                    n,
                    variant,
                    threads,
                    repeat,
                    elapsed,
                    visited,
                    max_distance
                ])

                file.flush()

                print(
                    f"{variant:25s} "
                    f"threads={threads} "
                    f"{elapsed:.9f} с"
                )


with open(
    results_dir / "final_summary.csv",
    "w",
    newline=""
) as file:
    writer = csv.writer(file)

    writer.writerow([
        "vertices",
        "variant",
        "threads",
        "mean",
        "median",
        "min",
        "max",
        "std",
        "speedup_vs_O0",
        "speedup_vs_O1",
        "thread_speedup",
        "efficiency"
    ])

    for n in SIZES:
        baseline_O0 = statistics.median(
            results[(n, "bfs_O0", 1)]
        )

        baseline_O1 = statistics.median(
            results[(n, "bfs_O1", 1)]
        )

        print(f"\n=== Итоги: {n} вершин ===")

        print(
            f"{'Вариант':25s} "
            f"{'Потоки':>6s} "
            f"{'Медиана, с':>14s} "
            f"{'R относительно O0':>18s} "
            f"{'R потоков':>10s} "
            f"{'E потоков':>10s}"
        )

        for variant, threads in configurations:
            times = results[(n, variant, threads)]

            mean = statistics.mean(times)
            median = statistics.median(times)
            minimum = min(times)
            maximum = max(times)
            std = statistics.stdev(times)

            speedup_O0 = baseline_O0 / median
            speedup_O1 = baseline_O1 / median

            if variant in parallel:
                baseline_thread = statistics.median(
                    results[(n, variant, 1)]
                )

                thread_speedup = baseline_thread / median
                efficiency = thread_speedup / threads

                speedup_text = f"{thread_speedup:.3f}"
                efficiency_text = f"{efficiency:.3f}"
            else:
                thread_speedup = ""
                efficiency = ""

                speedup_text = "-"
                efficiency_text = "-"

            writer.writerow([
                n,
                variant,
                threads,
                mean,
                median,
                minimum,
                maximum,
                std,
                speedup_O0,
                speedup_O1,
                thread_speedup,
                efficiency
            ])

            print(
                f"{variant:25s} "
                f"{threads:6d} "
                f"{median:14.9f} "
                f"{speedup_O0:18.3f} "
                f"{speedup_text:>10s} "
                f"{efficiency_text:>10s}"
            )