#include "bfs_levels_simd.hpp"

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

    Graph graph = generate_graph(n, probability, seed);

    double start_time = omp_get_wtime();

    std::vector<int> distance = bfs_levels_simd(graph, start);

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
    std::cout << "Посещено вершин: " << visited_count << '\n';
    std::cout << "Максимальное расстояние: " << max_distance << '\n';

    std::cout << std::fixed << std::setprecision(9)
              << "Время обхода: " << elapsed_time << " с\n";

    return 0;
}