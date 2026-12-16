#pragma once

#include "graph.hpp"

#include <vector>

inline std::vector<int> bfs_sequential(const Graph& graph, int start) {
    std::vector<int> distance(graph.n, -1);

    std::vector<int> queue;
    queue.reserve(graph.n);

    distance[start] = 0;
    queue.push_back(start);

    std::size_t head = 0;

    while (head < queue.size()) {
        int u = queue[head++];
        const std::uint8_t* row = graph.row(u);

        for (int v = 0; v < graph.n; ++v) {
            if (row[v] != 0 && distance[v] == -1) {
                distance[v] = distance[u] + 1;
                queue.push_back(v);
            }
        }
    }

    return distance;
}