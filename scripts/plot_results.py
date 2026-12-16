"""Графики результатов экспериментов BFS"""

import argparse
import csv
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--results", type=Path, default=Path("results"))
parser.add_argument("--output", type=Path, default=Path("plots"))
args = parser.parse_args()
args.output.mkdir(parents=True, exist_ok=True)

plt.rcParams.update({
    "font.family": "DejaVu Sans",
    "font.size": 11,
    "axes.spines.top": False,
    "axes.spines.right": False,
    "svg.fonttype": "none"
})

BLUE = "#2563a6"
ORANGE = "#c46d22"
GREEN = "#24866a"
GRAY = "#64748b"
SIZES = (5000, 10000)
THREADS = list(range(1, 9))


def read_csv(filename):
    with (args.results / filename).open(encoding="utf-8-sig", newline="") as file:
        return list(csv.DictReader(file))


def indexed(filename, *fields):
    rows = read_csv(filename)
    return {tuple(row[field] for field in fields): row for row in rows}


def ms(row):
    return float(row["median"]) * 1000


def save(fig, filename):
    for extension in ("png", "svg"):
        path = args.output / f"{filename}.{extension}"
        fig.savefig(path, dpi=300, bbox_inches="tight")
        print(f"Создан: {path}")
    plt.close(fig)


def time_axis(ax):
    ax.set_ylabel("Медианное время, мс")
    ax.grid(axis="y", alpha=0.25)
    ax.set_axisbelow(True)


def bars(ax, labels, values, colors):
    rects = ax.bar(range(len(labels)), values, color=colors, width=0.65)
    ax.set_xticks(range(len(labels)), labels)
    ax.bar_label(rects, fmt="%.2f", padding=3, fontsize=9)
    ax.set_ylim(0, max(values) * 1.22)
    time_axis(ax)


def grouped(ax, labels, values_a, values_b, names):
    x = list(range(len(labels)))
    width = 0.35
    a = ax.bar([i - width / 2 for i in x], values_a, width,
               color=BLUE, label=names[0])
    b = ax.bar([i + width / 2 for i in x], values_b, width,
               color=ORANGE, label=names[1])
    ax.set_xticks(x, labels)
    for rects in (a, b):
        ax.bar_label(rects, fmt="%.2f", padding=3, fontsize=9)
    ax.set_ylim(0, max(values_a + values_b) * 1.25)
    ax.legend(loc="upper right")
    time_axis(ax)


# 1. Уровни оптимизации компилятора
compiler = indexed("compiler_flags_summary.csv", "variant")
levels = range(4)
fig, ax = plt.subplots(figsize=(9, 5), layout="constrained")
grouped(
    ax, [f"-O{i}" for i in levels],
    [ms(compiler[(f"bfs_O{i}",)]) for i in levels],
    [ms(compiler[(f"bfs_O{i}_native",)]) for i in levels],
    ("Без -march=native", "С -march=native")
)
ax.set_title("Влияние оптимизаций компилятора (5000 вершин)")
save(fig, "01_compiler_flags")


# 2. Преобразование BFS и автоматическая векторизация
vec = indexed("vectorization_summary.csv", "variant")
fig, axes = plt.subplots(1, 2, figsize=(12, 5), layout="constrained")
bars(
    axes[0], ["Исходный BFS", "BFS по уровням"],
    [ms(vec[("bfs_O1_scalar",)]), ms(vec[("bfs_levels_scalar",)])],
    [GRAY, GREEN]
)
axes[0].set_title("Преобразование алгоритма (-O1, без SIMD)")
grouped(
    axes[1], ["-O1", "-O2", "-O3"],
    [ms(vec[(f"bfs_levels_O{i}_native_scalar",)]) for i in (1, 2, 3)],
    [ms(vec[(f"bfs_levels_O{i}_native_auto",)]) for i in (1, 2, 3)],
    ("Без векторизации", "Автоматическая SIMD")
)
axes[1].set_title("BFS по уровням с -march=native")
fig.suptitle("Подготовка алгоритма к векторизации (5000 вершин)")
save(fig, "02_vectorization")


# 3. Сравнение ширины SIMD и способов векторизации
simd = indexed("simd_summary.csv", "variant")
widths = (128, 256, 512)
fig, ax = plt.subplots(figsize=(9, 5), layout="constrained")
grouped(
    ax, [str(w) for w in widths],
    [ms(simd[(f"bfs_levels_auto_{w}",)]) for w in widths],
    [ms(simd[(f"bfs_levels_simd_{w}",)]) for w in widths],
    ("Автоматическая", "Полуавтоматическая")
)
ax.set_xlabel("Предпочтительная ширина вектора, бит")
ax.set_title("Сравнение способов SIMD-векторизации (5000 вершин)")
save(fig, "03_simd_width")


# 4. Выравнивание памяти
alignment = indexed("alignment_summary.csv", "variant")
fig, ax = plt.subplots(figsize=(10, 5), layout="constrained")
keys = ("bfs_levels_auto_512", "bfs_levels_simd_512",
        "bfs_aligned", "bfs_aligned_clause")
bars(
    ax,
    ["Автоматическая\nSIMD", "Полуавтоматическая\nSIMD",
     "Выровненные\nданные", "Выровненные данные\nи aligned"],
    [ms(alignment[(key,)]) for key in keys],
    [GRAY, BLUE, ORANGE, GREEN]
)
ax.set_title("Влияние выравнивания памяти (5000 вершин)")
save(fig, "04_alignment")


final = indexed("final_summary.csv", "vertices", "variant", "threads")


def result(n, variant, threads=1):
    return final[(str(n), variant, str(threads))]


# 5. Время многопоточной реализации
fig, axes = plt.subplots(1, 2, figsize=(12, 5), layout="constrained")
for n, ax in zip(SIZES, axes):
    for variant, name, color in (
        ("bfs_parallel_scalar", "Без SIMD", BLUE),
        ("bfs_parallel_simd", "С SIMD", ORANGE)
    ):
        ax.plot(THREADS, [ms(result(n, variant, p)) for p in THREADS],
                marker="o", color=color, label=name)
    ax.set_xticks(THREADS)
    ax.set_ylim(bottom=0)
    ax.set_xlabel("Количество потоков")
    ax.set_title(f"{n} вершин")
    ax.legend()
    time_axis(ax)
fig.suptitle("Влияние числа потоков на время обхода")
save(fig, "05_parallel_time")


# 6. Итоговое сравнение основных реализаций
fig, axes = plt.subplots(1, 2, figsize=(13, 6), layout="constrained")
for n, ax in zip(SIZES, axes):
    scalar_p = min(THREADS, key=lambda p: ms(result(n, "bfs_parallel_scalar", p)))
    simd_p = min(THREADS, key=lambda p: ms(result(n, "bfs_parallel_simd", p)))
    configs = [
        ("Исходный BFS, -O0", "bfs_O0", 1),
        ("Исходный BFS, -O1", "bfs_O1", 1),
        ("BFS по уровням, без SIMD", "bfs_levels_scalar", 1),
        ("Автоматическая SIMD, 512 бит", "bfs_levels_auto_512", 1),
        ("SIMD с aligned, 512 бит", "bfs_aligned_clause", 1),
        (f"OpenMP без SIMD ({scalar_p} пот.)", "bfs_parallel_scalar", scalar_p),
        (f"OpenMP + SIMD ({simd_p} пот.)", "bfs_parallel_simd", simd_p)
    ]
    values = [ms(result(n, variant, p)) for _, variant, p in configs]
    y = list(range(len(configs)))
    # Точки на логарифмической шкале позволяют различать быстрые варианты.
    ax.scatter(values, y, color=[GRAY, GRAY, BLUE, BLUE, ORANGE, GREEN, GREEN],
               s=65, zorder=3)
    for i, value in enumerate(values):
        ax.annotate(f"{value:.2f}", (value, i), xytext=(7, 0),
                    textcoords="offset points", va="center", fontsize=9)
    ax.set_yticks(y, [name for name, _, _ in configs])
    ax.invert_yaxis()
    ax.set_xscale("log")
    ax.set_xlim(min(values) * 0.8, max(values) * 1.9)
    ax.set_xlabel("Медианное время, мс (логарифмическая шкала)")
    ax.set_title(f"{n} вершин")
    ax.grid(axis="x", which="both", alpha=0.25)
fig.suptitle("Итоговое сравнение реализаций BFS")
save(fig, "06_final_comparison")


theory = indexed("theory_summary.csv", "vertices", "variant", "threads")


# 7–8. Сопоставление теории и эксперимента
for metric, ylabel, title, filename, scale in (
    ("speedup", "Ускорение, раз", "Ускорение по числу потоков",
     "07_speedup_theory", 1),
    ("efficiency", "Эффективность, %", "Эффективность использования потоков",
     "08_efficiency_theory", 100)
):
    fig, axes = plt.subplots(2, 2, figsize=(12, 8), layout="constrained",
                             sharex=True, sharey=True)
    for i, n in enumerate(SIZES):
        for j, (variant, label) in enumerate(
            (("scalar", "без SIMD"), ("simd", "с SIMD"))
        ):
            ax = axes[i, j]
            rows = [theory[(str(n), variant, str(p))] for p in THREADS]
            for suffix, color, style, text in (
                ("theory", BLUE, "--", "Закон Амдала"),
                ("actual", ORANGE, "-", "Эксперимент")
            ):
                values = [float(row[f"{metric}_{suffix}"]) * scale for row in rows]
                ax.plot(THREADS, values, marker="o", color=color,
                        linestyle=style, label=text)
            ax.set_title(f"{n} вершин, {label}")
            ax.set_xticks(THREADS)
            ax.set_ylim(bottom=0)
            if metric == "efficiency":
                ax.set_ylim(0, 105)
            ax.grid(alpha=0.25)
            ax.legend(loc="best")
            if i == 1:
                ax.set_xlabel("Количество потоков")
            if j == 0:
                ax.set_ylabel(ylabel)
    fig.suptitle(title + ": теория и эксперимент")
    save(fig, filename)

print("Все 8 графиков успешно построены.")
