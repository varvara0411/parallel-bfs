#pragma once

#include <cstddef>
#include <cstdint>
#include <random>
#include <vector>

struct Graph {
    int n;
    std::vector<std::uint8_t> adjacency;

    explicit Graph(int vertices)
        : n(vertices),
          adjacency(static_cast<std::size_t>(vertices) * vertices, 0) {}

    void add_edge(int u, int v) {
        adjacency[static_cast<std::size_t>(u) * n + v] = 1;
        adjacency[static_cast<std::size_t>(v) * n + u] = 1;
    }

    const std::uint8_t* row(int u) const {
        return adjacency.data() + static_cast<std::size_t>(u) * n;
    }
};

inline Graph generate_graph(int n, double probability, unsigned int seed) {
    Graph graph(n);

    std::mt19937 generator(seed);
    std::bernoulli_distribution edge(probability);

    for (int u = 0; u < n; ++u) {
        for (int v = u + 1; v < n; ++v) {
            if (edge(generator)) {
                graph.add_edge(u, v);
            }
        }
    }

    return graph;
}