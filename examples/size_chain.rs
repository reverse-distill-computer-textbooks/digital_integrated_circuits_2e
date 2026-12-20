const WIDTHS: [u32; 4] = [1, 2, 3, 4];

fn optimize(stages: u32, load: u32) -> u32 {
    let mut suffix = WIDTHS.map(|w| 12 * load / w);
    for _ in 1..stages {
        suffix = WIDTHS.map(|w| WIDTHS.iter().zip(suffix)
            .map(|(&next, cost)| 12 * next / w + cost).min().unwrap());
    }
    suffix[0]
}

fn oracle(stages: u32, load: u32) -> u32 {
    let mut best = u32::MAX;
    for path in 0..4_u32.pow(stages - 1) {
        let mut used = path;
        let mut last = 1;
        let mut cost = 0;
        for _ in 1..stages {
            let next = used % 4 + 1;
            cost += 12 * next / last;
            last = next;
            used /= 4;
        }
        best = best.min(cost + 12 * load / last);
    }
    best
}

fn main() {
    let mut count = 0;
    for stages in 1..=6 {
        for load in 1..=32 {
            assert_eq!(optimize(stages, load), oracle(stages, load));
            count += 1;
        }
    }
    println!("sizing fixtures={count} three_stage_load16={}/12", optimize(3, 16));
}
