"""Choose discrete inverter widths by backward dynamic programming."""
from itertools import product

WIDTHS = (1, 2, 3, 4)


def optimize(stages, load):
    suffix = {w: 12 * load // w for w in WIDTHS}
    for _ in range(stages - 1):
        suffix = {w: min(12 * next_w // w + suffix[next_w] for next_w in WIDTHS)
                  for w in WIDTHS}
    return suffix[1]


def oracle(stages, load):
    costs = []
    for middle in product(WIDTHS, repeat=stages - 1):
        path = (1, *middle, load)
        costs.append(sum(12 * b // a for a, b in zip(path, path[1:])))
    return min(costs)


def main():
    count = 0
    for stages in range(1, 7):
        for load in range(1, 33):
            assert optimize(stages, load) == oracle(stages, load)
            count += 1
    print(f"sizing fixtures={count} three_stage_load16={optimize(3, 16)}/12")


if __name__ == "__main__":
    main()
