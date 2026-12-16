#pragma once

#include "aligned_graph.hpp"

#include <algorithm>
#include <vector>
#include <omp.h>

inline std::vector<int> bfs_parallel(
    const AlignedGraph& graph,
    int start,
    int* used_threads = nullptr,
    double* kernel_time = nullptr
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

    const std::size_t n = graph.n;

    const std::size_t blocks =
        (n + BFS_ALIGNMENT - 1) / BFS_ALIGNMENT;

    while (!frontier.empty()) {
        std::fill_n(cand, n, 0);

        // Параллельное формирование множества кандидатов.
        #pragma omp parallel
        {
            int tid = omp_get_thread_num();
            int threads = omp_get_num_threads();

            if (tid == 0 && used_threads != nullptr) {
                *used_threads = threads;
            }

            std::size_t begin =
                (blocks * tid / threads) * BFS_ALIGNMENT;

            std::size_t end = std::min(
                n,
                (blocks * (tid + 1) / threads) * BFS_ALIGNMENT
            );

            if (begin < end) {
                std::uint8_t* segment = cand + begin;

                std::size_t count = end - begin;

                const bool measure = threads == 1 && kernel_time != nullptr;

                const double kernel_start = measure ? omp_get_wtime() : 0.0;

                for (int u : frontier) {
                    const std::uint8_t* row = graph.row(u) + begin;

                    #ifdef BFS_PARALLEL_SIMD
                        #pragma omp simd aligned(segment, row : 64)
                    #endif

                    for (std::size_t j = 0; j < count; ++j) {
                        segment[j] |= row[j];
                    }
                }

                if (measure) {
                    *kernel_time += omp_get_wtime() - kernel_start;
                }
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