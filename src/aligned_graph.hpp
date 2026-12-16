#pragma once

#include "graph.hpp"

#include <algorithm>
#include <cstdlib>
#include <memory>
#include <new>

inline constexpr std::size_t BFS_ALIGNMENT = 64;

using AlignedBytes =
    std::unique_ptr<std::uint8_t, decltype(&std::free)>;

inline AlignedBytes allocate_aligned_bytes(std::size_t size) {
    void* memory = nullptr;

    if (posix_memalign(&memory, BFS_ALIGNMENT, size) != 0) {
        throw std::bad_alloc();
    }

    return AlignedBytes(
        static_cast<std::uint8_t*>(memory),
        &std::free
    );
}

struct AlignedGraph {
    int n;
    std::size_t stride;
    AlignedBytes adjacency;

    explicit AlignedGraph(const Graph& graph)
        : n(graph.n),
          stride(
              (static_cast<std::size_t>(n) + BFS_ALIGNMENT - 1)
              / BFS_ALIGNMENT * BFS_ALIGNMENT
          ),
          adjacency(
              allocate_aligned_bytes(stride * n)
          ) {
        std::fill_n(adjacency.get(), stride * n, 0);

        for (int u = 0; u < n; ++u) {
            std::copy_n(
                graph.row(u),
                n,
                adjacency.get() + static_cast<std::size_t>(u) * stride
            );
        }
    }

    const std::uint8_t* row(int u) const {
        return adjacency.get()
               + static_cast<std::size_t>(u) * stride;
    }
};