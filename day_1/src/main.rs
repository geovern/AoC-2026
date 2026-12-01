use std::error::Error;
use std::fs;

fn main() -> Result<(), Box<dyn Error>> {
    let contents = fs::read_to_string("input.txt")?;

    let ids: Vec<i32> = contents
        .lines()
        .map(|line| line.trim().parse::<i32>())
        .collect::<Result<Vec<i32>, _>>()?;

    println!("{} IDs in input.txt", ids.len());
    Ok(())
}
