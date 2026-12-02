use std::collections::HashMap;
use std::{fs, io};

fn main() -> Result<(), io::Error> {
    if let Ok(input) = fs::read_to_string("input.txt") {
        let mut count = HashMap::<i32, i32>::new();
        for line in input.lines() {
            let num: i32 = line.parse().unwrap();
            if let Some(c) = count.get(&num) {
                count.insert(num, c + 1);
            } else {
                count.insert(num, 1);
            }
        }

        let keys: Vec<i32> = count.keys().copied().collect();
        let mut sorted: [(i32, i32); 3] = [(0, 1000000); 3];

        for key in keys {
            let val = *count.get(&key).unwrap();
            if val < sorted[2].1 {
                if val < sorted[1].1 {
                    if val < sorted[0].1 {
                        sorted = [(key, val), sorted[0], sorted[1]]
                    } else {
                        sorted = [sorted[0], (key, val), sorted[1]]
                    }
                } else {
                    sorted = [sorted[0], sorted[1], (key, val)]
                }
            }
        }

        println!("{}", sorted[0].0 * sorted[1].0 * sorted[2].0)
    }

    Ok(())
}
