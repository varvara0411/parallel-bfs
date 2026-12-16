#include "bfs_parallel_profile.hpp"

#include <algorithm>
#include <iomanip>
#include <iostream>
#include <string>
#include <vector>
#include <omp.h>

int main(int argc, char* argv[]) {
    int n = 5000;

    if (argc > 1) {
        try {
            n = std::stoi(argv[1]);
        } catch (const std::exception&) {
            std::cerr << "Некорректное количество вершин\n";
            return 1;
        }
    }

    if (n <= 0) {
        std::cerr << "Количество вершин должно быть положительным\n";
        return 1;
    }

    const double probability = 0.01;
    const unsigned int seed = 42;
    const int start = 0;

    AlignedGraph graph(generate_graph(n, probability, seed));

    omp_set_dynamic(0);

    int actual_threads = 0;
    double kernel_time = 0.0;

    double start_time = omp_get_wtime();

    std::vector<int> distance = bfs_parallel(graph, start, &actual_threads, &kernel_time);
    
    double elapsed_time = omp_get_wtime() - start_time;

    int visited_count = std::count_if(
        distance.begin(),
        distance.end(),
        [](int d) { return d >= 0; }
    );

    int max_distance = *std::max_element(
        distance.begin(),
        distance.end()
    );

    std::cout << "Количество вершин: " << n << '\n';
    std::cout << "Количество потоков: " << actual_threads << '\n';
    std::cout << "Посещено вершин: " << visited_count << '\n';
    std::cout << "Максимальное расстояние: " << max_distance << '\n';

    std::cout << std::fixed << std::setprecision(9)
              << "Время обхода: " << elapsed_time << " с\n";
    
    std::cout << "Время объединения строк: " << kernel_time << " с\n";
    
    std::cout << "Шаг строки: " << graph.stride << " байт\n";

    bool rows_aligned = true;

    for (int u = 0; u < graph.n; ++u) {
        if (reinterpret_cast<std::uintptr_t>(graph.row(u)) % 64 != 0) {
            rows_aligned = false;
            break;
        }
    }

    std::cout << "Выравнивание всех строк: "
              << (rows_aligned ? "Да" : "Нет") << '\n';

    if (!rows_aligned) {
        return 1;
    }

    return 0;
}