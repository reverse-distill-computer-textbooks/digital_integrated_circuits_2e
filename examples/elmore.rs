fn moments(p: &[usize], r: &[u32], c: &[u32]) -> Vec<u32> {
    let mut downstream = c.to_vec();
    for i in (1..p.len()).rev() {
        downstream[p[i]] += downstream[i];
    }
    let mut delay = vec![0; p.len()];
    for i in 1..p.len() {
        delay[i] = delay[p[i]] + r[i] * downstream[i];
    }
    delay
}

fn oracle(p: &[usize], r: &[u32], c: &[u32]) -> Vec<u32> {
    let paths: Vec<u32> = (0..p.len()).map(|mut i| {
        let mut path = 0;
        while i > 0 {
            path |= 1 << i;
            i = p[i];
        }
        path
    }).collect();
    paths.iter().map(|&target| paths.iter().zip(c).map(|(&sink, &cap)| {
        cap * (1..r.len()).filter(|&e| (target & sink) & (1 << e) != 0)
            .map(|e| r[e]).sum::<u32>()
    }).sum()).collect()
}

fn main() {
    let mut count = 0;
    for p2 in 0..2 {
        for p3 in 0..3 {
            let p = [0, 0, p2, p3];
            for a in 0..8 {
                for b in 0..8 {
                    let r = [0, 1+2*(a&1), 1+2*((a>>1)&1), 1+2*((a>>2)&1)];
                    let c = [0, 1+3*(b&1), 1+3*((b>>1)&1), 1+3*((b>>2)&1)];
                    assert_eq!(moments(&p, &r, &c), oracle(&p, &r, &c));
                    count += 1;
                }
            }
        }
    }
    println!("elmore fixtures={count} fork_sink={}", moments(&[0,0,1,1], &[0,2,3,6], &[0,1,4,2])[2]);
}
