fn main() {
    let input = include_str!("../input.txt");

    let mut count = [0u16; 1000];
    let mut num = 0usize;
    let mut has_digits = false;

    for &b in input.as_bytes() {
        if b.is_ascii_digit() {
            num = num * 10 + (b - b'0') as usize;
            has_digits = true;
        } else if has_digits {
            count[num] += 1;
            num = 0;
            has_digits = false;
        }
    }
    if has_digits {
        count[num] += 1;
    }

    let mut sorted: [(usize, u16); 3] = [(0, 0); 3];

    for (key, &val) in count.iter().enumerate() {
        if val > sorted[2].1 {
            if val > sorted[1].1 {
                if val > sorted[0].1 {
                    sorted = [(key, val), sorted[0], sorted[1]];
                } else {
                    sorted = [sorted[0], (key, val), sorted[1]];
                }
            } else {
                sorted = [sorted[0], sorted[1], (key, val)];
            }
        }
    }

    println!("{}", sorted[0].0 * sorted[1].0 * sorted[2].0);
}
