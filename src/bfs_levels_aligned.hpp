#pragma once

#include "aligned_graph.hpp"

#include <algorithm>
#include <vector>

inline std::vector<int> bfs_levels_aligned(
    const AlignedGraph& graph, int start
) {
    std::vector<int> distance(graph.n, -1);

    AlignedBytes candidates =
        allocate_aligned_bytes(graph.n);

    std::uint8_t* cand = candidates.get();

    std::fill_n(cand, graph.n, 0);

    std::vector<int> frontier;
    std::vector<int> next;

    frontier.reserve(graph.n);
    next.reserve(graph.n);

    distance[start] = 0;
    frontier.push_back(start);

    int level = 0;

    while (!frontier.empty()) {
        std::fill_n(cand, graph.n, 0);

        // Формирование множества кандидатов.
        for (int u : frontier) {
            const std::uint8_t* row = graph.row(u);

#ifdef BFS_ASSUME_ALIGNED
            #pragma omp simd aligned(cand, row : 64)
#else
            #pragma omp simd
#endif
            for (int v = 0; v < graph.n; ++v) {
                cand[v] |= row[v];
            }
        }

        // Формирование следующего уровня.
        next.clear();

        for (int v = 0; v < graph.n; ++v) {
            if (cand[v] != 0 && distance[v] == -1) {
                distance[v] = level + 1;
                next.push_back(v);
            }
        }

        frontier.swap(next);
        ++level;
    }

    return distance;
}