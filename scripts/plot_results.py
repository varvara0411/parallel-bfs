"""Графики результатов экспериментов BFS. Запуск из корня репозитория."""

import argparse
import csv
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib import font_manager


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
# Вертикальное расположение графиков для удобного чтения в отчёте.
vec = indexed("vectorization_summary.csv", "variant")
available_fonts = {font.name for font in font_manager.fontManager.ttflist}
report_font = next((name for name in ("Liberation Serif", "Times New Roman",
                                     "DejaVu Serif")
                    if name in available_fonts), "DejaVu Serif")
REPORT_STYLE = {
    "font.family": report_font,
    "font.size": 10
}

with plt.rc_context(REPORT_STYLE):
    fig, axes = plt.subplots(2, 1, figsize=(6.55, 5.8), layout="constrained")
    ax = axes[0]
    values = [ms(vec[("bfs_O1_scalar",)]), ms(vec[("bfs_levels_scalar",)])]
    rects = ax.bar([0, 1], values, color=[BLUE, GREEN], width=0.55)
    ax.bar_label(rects, fmt="%.2f", padding=3)
    ax.set_xticks([0, 1], ["Исходный BFS", "BFS по уровням"])
    ax.set_ylim(0, max(values) * 1.24)
    ax.set_title("Преобразование алгоритма (-O1, без SIMD)")

    ax = axes[1]
    x = [0, 1, 2]
    all_values = []
    for j, (suffix, label, color) in enumerate((
        ("scalar", "Без векторизации", BLUE),
        ("auto", "Автоматическая SIMD", ORANGE)
    )):
        values = [ms(vec[(f"bfs_levels_O{i}_native_{suffix}",)])
                  for i in (1, 2, 3)]
        all_values.extend(values)
        rects = ax.bar([i + (j - 0.5) * 0.34 for i in x], values,
                       width=0.34, color=color, label=label)
        ax.bar_label(rects, fmt="%.2f", padding=2, fontsize=9)
    ax.set_xticks(x, ["-O1", "-O2", "-O3"])
    # Запас по высоте, чтобы легенда не перекрывала подписи столбцов.
    ax.set_ylim(0, max(all_values) * 1.48)
    ax.set_title("BFS по уровням с -march=native")
    ax.legend(loc="upper right", fontsize=9)
    for ax in axes:
        ax.set_ylabel("Медианное время, мс")
        ax.grid(axis="y", alpha=0.2)
        ax.set_axisbelow(True)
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
with plt.rc_context(REPORT_STYLE):
    fig, axes = plt.subplots(2, 1, figsize=(6.55, 5.6),
                             layout="constrained")
    for n, ax in zip(SIZES, axes):
        for variant, name, color in (
            ("bfs_parallel_scalar", "Без SIMD", BLUE),
            ("bfs_parallel_simd", "С SIMD", ORANGE)
        ):
            ax.plot(THREADS, [ms(result(n, variant, p)) for p in THREADS],
                    marker="o", color=color, label=name)
        ax.set_xticks(THREADS)
        ax.set_ylim(bottom=0)
        ax.set_title(f"{n} вершин")
        ax.set_ylabel("Медианное время, мс")
        ax.grid(alpha=0.22)
        ax.legend(loc="upper right")
    axes[1].set_xlabel("Количество потоков")
    save(fig, "05_parallel_time")


# 6. Итоговое сравнение основных реализаций
# Обе размерности графа показаны на общей логарифмической шкале.
with plt.rc_context(REPORT_STYLE):
    fig, ax = plt.subplots(figsize=(6.55, 4.0), layout="constrained")
    configs = [
        ("Исходный BFS, -O0", "bfs_O0"),
        ("Исходный BFS, -O1", "bfs_O1"),
        ("BFS по уровням, без SIMD", "bfs_levels_scalar"),
        ("Автоматическая SIMD, 512 бит", "bfs_levels_auto_512"),
        ("SIMD с aligned, 512 бит", "bfs_aligned_clause"),
        ("OpenMP без SIMD (лучший p)", "bfs_parallel_scalar"),
        ("OpenMP + SIMD (лучший p)", "bfs_parallel_simd")
    ]
    all_values = []
    for j, (n, color) in enumerate(zip(SIZES, (BLUE, ORANGE))):
        values, counts = [], []
        for _, variant in configs:
            p = (min(THREADS, key=lambda p: ms(result(n, variant, p)))
                 if variant.startswith("bfs_parallel") else 1)
            counts.append(p)
            values.append(ms(result(n, variant, p)))
        all_values.extend(values)
        y = [i + (j - 0.5) * 0.23 for i in range(len(configs))]
        ax.scatter(values, y, color=color, label=f"{n} вершин",
                   s=30, zorder=3)
        for i, (value, yy) in enumerate(zip(values, y)):
            label = f"{value:.2f}"
            if i >= 5:
                label += f" (p={counts[i]})"
            ax.annotate(label, (value, yy), xytext=(4, 0),
                        textcoords="offset points", va="center", fontsize=8)
    ax.set_yticks(range(len(configs)), [name for name, _ in configs])
    ax.invert_yaxis()
    ax.set_xscale("log")
    ax.set_xlim(min(all_values) * 0.75, max(all_values) * 1.9)
    ax.xaxis.set_minor_formatter(matplotlib.ticker.NullFormatter())
    ax.set_xlabel("Медианное время, мс (логарифмическая шкала)")
    ax.grid(axis="x", which="both", alpha=0.22)
    ax.legend(loc="lower right", fontsize=9)
    save(fig, "06_final_comparison")


theory = indexed("theory_summary.csv", "vertices", "variant", "threads")


# 7–8. Сопоставление теории и эксперимента
with plt.rc_context(REPORT_STYLE):
    for metric, ylabel, filename, scale in (
        ("speedup", "Ускорение, раз", "07_speedup_theory", 1),
        ("efficiency", "Эффективность, %", "08_efficiency_theory", 100)
    ):
        fig, axes = plt.subplots(2, 2, figsize=(6.55, 6.6),
                                 layout="constrained",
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
                    values = [float(row[f"{metric}_{suffix}"]) * scale
                              for row in rows]
                    ax.plot(THREADS, values, marker="o", markersize=3.5,
                            color=color, linestyle=style, label=text)
                ax.set_title(f"{n} вершин, {label}", fontsize=10)
                ax.set_xticks(THREADS)
                ax.set_ylim(bottom=0)
                if metric == "efficiency":
                    ax.set_ylim(0, 105)
                ax.grid(alpha=0.25)
                ax.legend(fontsize=8, loc="best")
                if i == 1:
                    ax.set_xlabel("Количество потоков")
                if j == 0:
                    ax.set_ylabel(ylabel)
        save(fig, filename)

print("Все 8 графиков успешно построены.")
