# Parallel BFS

Исследование методов оптимизации алгоритма обхода графа в ширину (Breadth-First Search, BFS) на языке C++ с использованием SIMD-векторизации и многопоточности OpenMP.

Граф представлен матрицей смежности. Реализации определяют расстояния от начальной вершины до остальных вершин графа. Время генерации графа не входит во время обхода. Основные эксперименты проведены на случайных неориентированных графах из 5000 и 10000 вершин.

## Реализованные оптимизации

- Исследование уровней оптимизации компилятора GCC.
- Преобразование алгоритма в обход по уровням для векторизации.
- Автоматическая и полуавтоматическая SIMD-векторизация.
- Исследование векторных регистров шириной 128, 256 и 512 бит.
- Выравнивание данных в памяти.
- Распараллеливание с использованием OpenMP.
- Совмещение многопоточности и SIMD-векторизации.
- Сравнение экспериментальных результатов с теоретическими по закону Амдала.

## Структура проекта

| Папка | Содержимое |
|---|---|
| `src/` | Исходный код реализаций BFS |
| `tests/` | Тесты корректности |
| `scripts/` | Скрипты на Python для измерений, обработки результатов и построения графиков |
| `asm/` | Ассемблерный код, сгенерированный компилятором |
| `results/` | Результаты экспериментов и диагностика компилятора |
| `plots/` | Графики экспериментальных результатов |

## Среда выполнения

- Ubuntu 24.04.1 LTS (WSL2).
- Intel Core i7-1165G7, 4 физических ядра и 8 логических процессоров.
- Векторные расширения SSE, AVX, AVX2 и AVX-512.
- GCC 13.3.0.
- C++17.
- OpenMP.
- GNU GDB 15.1.
- Python 3 и Matplotlib.

Команды ниже выполняются в Bash из корневой папки репозитория. Ключ `-march=native` разрешает компилятору использовать инструкции, доступные на текущем процессоре. Для воспроизведения 512-битных сборок и сопоставления с экспериментальными результатами необходим процессор с поддержкой соответствующих расширений AVX-512.

## Компиляция и запуск основных реализаций

Создание папки для исполняемых файлов:

```bash
mkdir -p build
```

### 1. Исходная реализация без оптимизаций

```bash
g++ -std=c++17 -O0 -fopenmp \
    src/bfs_sequential.cpp -o build/bfs_O0

./build/bfs_O0 5000
```

### 2. Исходная реализация с оптимизациями компилятора

По результатам исследования исходного BFS выбран уровень оптимизации `-O1`.

```bash
g++ -std=c++17 -O1 -fopenmp \
    src/bfs_sequential.cpp -o build/bfs_O1

./build/bfs_O1 5000
```

### 3. Полуавтоматическая векторизация с выравниванием данных

Для объединения строк матрицы используется директива `omp simd` с указанием выравнивания `aligned`.

```bash
g++ -std=c++17 -O2 -march=native \
    -mprefer-vector-width=512 \
    -ftree-vectorize -fopenmp \
    -DBFS_ASSUME_ALIGNED \
    src/bfs_levels_aligned.cpp -o build/bfs_aligned_clause

./build/bfs_aligned_clause 5000
```

### 4. Многопоточная реализация с SIMD-векторизацией

```bash
g++ -std=c++17 -O2 -march=native \
    -mprefer-vector-width=512 \
    -ftree-vectorize -fopenmp \
    -DBFS_PARALLEL_SIMD \
    src/bfs_parallel.cpp -o build/bfs_parallel_simd
```

Настройка параметров OpenMP, используемых в итоговых экспериментах:

```bash
export OMP_DYNAMIC=FALSE
export OMP_PLACES=cores
export OMP_PROC_BIND=spread
export OMP_WAIT_POLICY=PASSIVE
```

Примеры запуска с числом потоков, при котором получено минимальное медианное время для каждого размера графа:

```bash
OMP_NUM_THREADS=2 ./build/bfs_parallel_simd 5000
OMP_NUM_THREADS=4 ./build/bfs_parallel_simd 10000
```

Число вершин задаётся аргументом командной строки, а число потоков OpenMP — переменной окружения `OMP_NUM_THREADS`.

## Дополнительные сборки

Следующие команды позволяют подготовить остальные исполняемые файлы, необходимые для повторного проведения вычислительных экспериментов.

### Исследование ключей компилятора

```bash
for level in 0 1 2 3; do
    g++ -std=c++17 -O${level} -fopenmp \
        src/bfs_sequential.cpp -o build/bfs_O${level}

    g++ -std=c++17 -O${level} -march=native -fopenmp \
        src/bfs_sequential.cpp -o build/bfs_O${level}_native
done
```

### Преобразование алгоритма и автоматическая векторизация

```bash
g++ -std=c++17 -O1 -fno-tree-vectorize -fopenmp \
    src/bfs_sequential.cpp -o build/bfs_O1_scalar

g++ -std=c++17 -O1 -fno-tree-vectorize -fopenmp \
    src/bfs_levels.cpp -o build/bfs_levels_scalar

for level in 1 2 3; do
    g++ -std=c++17 -O${level} -march=native \
        -fno-tree-vectorize -fopenmp \
        src/bfs_levels.cpp -o build/bfs_levels_O${level}_native_scalar

    g++ -std=c++17 -O${level} -march=native \
        -ftree-vectorize -fopenmp \
        src/bfs_levels.cpp -o build/bfs_levels_O${level}_native_auto
done
```

### Сравнение автоматической и полуавтоматической векторизации

```bash
for width in 128 256 512; do
    g++ -std=c++17 -O2 -march=native \
        -mprefer-vector-width=${width} -ftree-vectorize -fopenmp \
        src/bfs_levels.cpp -o build/bfs_levels_auto_${width}

    g++ -std=c++17 -O2 -march=native \
        -mprefer-vector-width=${width} -ftree-vectorize -fopenmp \
        src/bfs_levels_simd.cpp -o build/bfs_levels_simd_${width}
done
```

### Выравнивание данных без указания `aligned`

```bash
g++ -std=c++17 -O2 -march=native \
    -mprefer-vector-width=512 -ftree-vectorize -fopenmp \
    src/bfs_levels_aligned.cpp -o build/bfs_aligned
```

### Многопоточная реализация без SIMD-векторизации

```bash
g++ -std=c++17 -O2 -march=native \
    -mprefer-vector-width=512 -fno-tree-vectorize -fopenmp \
    src/bfs_parallel.cpp -o build/bfs_parallel_scalar
```

### Сборки с дополнительным измерением времени

Для оценки доли последовательных вычислений по закону Амдала отдельно измеряется время объединения строк матрицы.

```bash
g++ -std=c++17 -O2 -march=native \
    -mprefer-vector-width=512 -fno-tree-vectorize -fopenmp \
    src/bfs_parallel_profile.cpp -o build/bfs_profile_scalar

g++ -std=c++17 -O2 -march=native \
    -mprefer-vector-width=512 -ftree-vectorize -fopenmp \
    -DBFS_PARALLEL_SIMD \
    src/bfs_parallel_profile.cpp -o build/bfs_profile_simd
```

## Проверка корректности

Проверяются массивы расстояний, полученные исходной и оптимизированными реализациями BFS. Для многопоточных вариантов без SIMD и с SIMD выполняется по 11 тестов для каждого числа потоков от 1 до 8.

```bash
for mode in scalar simd; do
    if [ "$mode" = "scalar" ]; then
        flags=(-fno-tree-vectorize)
    else
        flags=(-ftree-vectorize -DBFS_PARALLEL_SIMD)
    fi

    g++ -std=c++17 -O2 -march=native \
        -mprefer-vector-width=512 "${flags[@]}" \
        -fopenmp -Isrc -DBFS_ASSUME_ALIGNED \
        tests/test_bfs.cpp -o build/test_bfs

    for threads in $(seq 1 8); do
        echo "=== ${mode}, threads: ${threads} ==="
        OMP_NUM_THREADS=${threads} OMP_DYNAMIC=FALSE \
        OMP_PLACES=cores OMP_PROC_BIND=spread \
        OMP_WAIT_POLICY=PASSIVE ./build/test_bfs
    done
done
```

## Вычислительные эксперименты

В репозитории уже сохранены результаты проведённых измерений. Для повторного проведения экспериментов необходимо подготовить все приведённые выше сборки, после чего запустить скрипты в следующем порядке:

```bash
mkdir -p results

python3 scripts/benchmark_compiler.py
python3 scripts/benchmark_vectorization.py
python3 scripts/benchmark_simd.py
python3 scripts/benchmark_alignment.py
python3 scripts/benchmark_final.py
python3 scripts/benchmark_theory.py
```

| Скрипт | Назначение |
|---|---|
| `benchmark_compiler.py` | Сравнение уровней оптимизации компилятора |
| `benchmark_vectorization.py` | Оценка преобразования алгоритма и автоматической векторизации |
| `benchmark_simd.py` | Сравнение способов векторизации и ширины векторных регистров |
| `benchmark_alignment.py` | Исследование влияния выравнивания |
| `benchmark_final.py` | Итоговое сравнение последовательных и многопоточных реализаций |
| `benchmark_theory.py` | Сравнение экспериментальных и теоретических значений ускорения и эффективности |

Время выполнения измеряется в десяти основных запусках для каждой конфигурации. Для сопоставления вариантов используется медианное время. Результаты сохраняются в CSV-файлах папки `results/`. Повторный запуск скриптов измерений может перезаписать сохранённые результаты. Новые значения времени могут отличаться от приведённых в отчёте.

## Построение графиков

Графики строятся на основе сохранённых результатов измерений. Для их построения повторно запускать вычислительные эксперименты не нужно.

```bash
python3 scripts/plot_results.py
```

## Результаты

Медианное время обхода для четырёх основных вариантов программы по итоговой серии измерений:

| Реализация | 5000 вершин, мс | 10000 вершин, мс |
|---|---:|---:|
| Исходная без оптимизаций (`-O0`) | 45,808 | 153,169 |
| Исходная с оптимизациями компилятора (`-O1`) | 27,486 | 79,001 |
| Полуавтоматическая SIMD-векторизация с `aligned`, 512 бит | 2,038 | 5,526 |
| OpenMP + SIMD, 512 бит | 1,600 (2 потока) | 4,753 (4 потока) |

Максимальное экспериментальное ускорение относительно исходной реализации без оптимизаций:

| Количество вершин | Количество потоков | Ускорение |
|---:|---:|---:|
| 5000 | 2 | 28,64 |
| 10000 | 4 | 32,22 |

Результаты получены при совместном использовании SIMD-векторизации и многопоточности OpenMP. Фактическое ускорение от распараллеливания оказалось ниже идеализированной оценки по закону Амдала. Увеличение числа потоков не всегда приводит к сокращению времени обхода.
