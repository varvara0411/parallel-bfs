#include "bfs_parallel.hpp"
#include "bfs_levels_aligned.hpp"
#include "bfs_levels_simd.hpp"
#include "bfs_levels.hpp"
#include "bfs_sequential.hpp"

#include <iostream>
#include <string>
#include <vector>

bool check_test(const std::string& name,
                const Graph& graph,
                int start,
                const std::vector<int>& expected) {
    std::vector<int> actual = bfs_sequential(graph, start);
    std::vector<int> transformed = bfs_levels(graph, start);
    std::vector<int> simd = bfs_levels_simd(graph, start);
    
    AlignedGraph aligned_graph(graph);

    std::vector<int> aligned = bfs_levels_aligned(aligned_graph, start);
    
    std::vector<int> parallel = bfs_parallel(aligned_graph, start);

    if (actual == expected && transformed == expected && simd == expected && aligned == expected && parallel == expected) {
        std::cout << "[OK] " << name << '\n';
        return true;
    }

    std::cout << "[FAIL] " << name << '\n';

    std::cout << "Ожидаемый результат: ";
    for (int d : expected) {
        std::cout << d << ' ';
    }

    std::cout << "\nРезультат исходного BFS: ";
    for (int d : actual) {
        std::cout << d << ' ';
    }

    std::cout << "\nРезультат BFS по уровням: ";
    for (int d : transformed) {
        std::cout << d << ' ';
    }

    std::cout << "\nРезультат BFS с omp simd: ";
    for (int d : simd) {
        std::cout << d << ' ';
    }

    std::cout << "\nРезультат BFS с выравниванием: ";

    for (int d : aligned) {
        std::cout << d << ' ';
    }

    std::cout << "\nРезультат многопоточного BFS: ";

    for (int d : parallel) {
        std::cout << d << ' ';
    }

    std::cout << '\n';

    return false;
}

int main() {
    int failures = 0;

    // Тест 1. Граф из одной вершины.
    Graph g1(1);

    failures += !check_test(
        "Граф из одной вершины", g1, 0, {0}
    );

    // Тест 2. Граф без рёбер.
    Graph g2(4);

    failures += !check_test(
        "Граф без рёбер", g2, 2, {-1, -1, 0, -1}
    );

    // Тест 3. Линейный граф.
    Graph g3(5);

    g3.add_edge(0, 1);
    g3.add_edge(1, 2);
    g3.add_edge(2, 3);
    g3.add_edge(3, 4);

    failures += !check_test(
        "Линейный граф", g3, 0, {0, 1, 2, 3, 4}
    );

    // Тест 4. Несвязный граф с циклом.
    Graph g4(6);

    g4.add_edge(0, 1);
    g4.add_edge(0, 2);
    g4.add_edge(1, 3);
    g4.add_edge(2, 3);
    g4.add_edge(3, 4);

    failures += !check_test(
        "Несвязный граф с циклом",
        g4, 0, {0, 1, 1, 2, 3, -1}
    );

    // Тест 5. Обход из другой начальной вершины.
    failures += !check_test(
        "Обход из вершины 4",
        g4, 4, {3, 2, 2, 1, 0, -1}
    );

    // Тест 6. Полный граф.
    Graph g5(4);

    for (int u = 0; u < g5.n; ++u) {
        for (int v = u + 1; v < g5.n; ++v) {
            g5.add_edge(u, v);
        }
    }

    failures += !check_test(
        "Полный граф", g5, 2, {1, 1, 0, 1}
    );
    
    // Дополнительные проверки случайных графов.
    for (int n : {65, 127, 1000, 5000, 10000}) {
        double probability = n < 1000 ? 0.1 : 0.01;

        Graph graph = generate_graph(n, probability, 42);

        std::vector<int> expected = bfs_sequential(graph, 0);

        failures += !check_test(
            "Случайный граф, n = " + std::to_string(n),
            graph, 0, expected
        );
    }

    if (failures == 0) {
        std::cout << "\nВсе 11 тестов пройдены успешно.\n";
        return 0;
    }

    std::cout << "\nКоличество непройденных тестов: "
              << failures << '\n';

    return 1;
}