use std::fs::File;
use std::io::{self, BufRead};

fn main() -> std::io::Result<()> {
    let file = File::open("input.txt")?;
    let reader = io::BufReader::new(file).lines();

    let mut gval = 50;
    let mut zeros = 0;

    for line in reader.map_while(Result::ok) {
        let mut cs = line.chars();
        let op = cs.next().unwrap();
        let s = cs.clone().collect::<String>();
        let val = s.parse::<i32>().unwrap();

        println!("{} {}", s, val);

        match op {
            'L' => {
                gval -= val;
                gval += 1000;
                gval %= 100;
            },
            'R' => {
                gval += val;
                gval %= 100;
            },
            _ => print!("wierd shit going on")
        }

        if gval == 0 {
            zeros += 1;
        }
    }

    println!("Zero count {}", zeros);

    // println!("{:?}", arr.collect::<Vec<_>>());

    Ok(())
}
