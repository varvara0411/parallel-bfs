#pragma once

#include "graph.hpp"

#include <algorithm>
#include <vector>

inline std::vector<int> bfs_levels_simd(const Graph& graph, int start) {
    std::vector<int> distance(graph.n, -1);

    std::vector<std::uint8_t> candidates(graph.n, 0);

    std::vector<int> frontier;
    std::vector<int> next;

    frontier.reserve(graph.n);
    next.reserve(graph.n);

    distance[start] = 0;
    frontier.push_back(start);

    int level = 0;

    while (!frontier.empty()) {
        std::fill(candidates.begin(), candidates.end(), 0);

        // Формирование множества кандидатов.
        for (int u : frontier) {
            const std::uint8_t* row = graph.row(u);

            #pragma omp simd
            for (int v = 0; v < graph.n; ++v) {
                candidates[v] |= row[v];
            }
        }

        // Формирование следующего уровня.
        next.clear();

        for (int v = 0; v < graph.n; ++v) {
            if (candidates[v] != 0 && distance[v] == -1) {
                distance[v] = level + 1;
                next.push_back(v);
            }
        }

        frontier.swap(next);
        ++level;
    }

    return distance;
}