"""Integer Elmore moments on rooted RC trees."""
from itertools import product


def moments(parent, resistance, cap):
    downstream = cap[:]
    for i in range(len(parent) - 1, 0, -1):
        downstream[parent[i]] += downstream[i]
    delay = [0] * len(parent)
    for i in range(1, len(parent)):
        delay[i] = delay[parent[i]] + resistance[i] * downstream[i]
    return delay


def oracle(parent, resistance, cap):
    path = []
    for node in range(len(parent)):
        edges = set()
        while node:
            edges.add(node)
            node = parent[node]
        path.append(edges)
    return [sum(c * sum(resistance[e] for e in target & sink)
                for c, sink in zip(cap, path)) for target in path]


def main():
    count = 0
    for shape in product(range(1), range(2), range(3)):
        parent = [0, *shape]
        for r in product((1, 3), repeat=3):
            resistance = [0, *r]
            for c in product((1, 4), repeat=3):
                cap = [0, *c]
                assert moments(parent, resistance, cap) == oracle(parent, resistance, cap)
                count += 1
    print(f"elmore fixtures={count} fork_sink={moments([0, 0, 1, 1], [0, 2, 3, 6], [0, 1, 4, 2])[2]}")


if __name__ == "__main__":
    main()
