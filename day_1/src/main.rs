use std::error::Error;
use std::fs;

fn main() -> Result<(), Box<dyn Error>> {
    let contents = fs::read_to_string("input.txt")?;

    let ids: Vec<usize> = contents
        .lines()
        .filter(|line| !line.trim().is_empty())
        .map(|line| line.trim().parse::<usize>())
        .collect::<Result<Vec<usize>, _>>()?;

    let mut counts = vec![0usize; ids.len()];

    for &x in &ids {
        if let Some(val) = counts.get_mut(x) {
            *val += 1;
        } else {
            eprintln!(
                "index {} is out of bounds (max index: {})",
                x,
                counts.len() - 1
            );
        }
    }

    println!("{} IDs in input.txt", ids.len());

    if let Some((a, b, c)) = top_three_ids(&counts) {
        let mult = a * b * c;
        println!("Top 3 IDs: ({}, {}, {}), Solution 1: {}", a, b, c, mult);
    }

    if let Some((a, b, c)) = bot_three_ids(&counts) {
        let mult = a * b * c;
        println!("Top 3 IDs: ({}, {}, {}), Solution 2: {}", a, b, c, mult);
    }

    Ok(())
}

fn top_three_ids(counts: &[usize]) -> Option<(usize, usize, usize)> {
    if counts.len() < 3 {
        return None;
    }

    // Track the top 3 as (id, count)
    let mut top = [(0, 0); 3];

    for (id, &count) in counts.iter().enumerate() {
        if count > top[0].1 {
            top[2] = top[1];
            top[1] = top[0];
            top[0] = (id, count);
        } else if count > top[1].1 {
            top[2] = top[1];
            top[1] = (id, count);
        } else if count > top[2].1 {
            top[2] = (id, count);
        }
    }

    Some((top[0].0, top[1].0, top[2].0))
}

fn bot_three_ids(counts: &[usize]) -> Option<(usize, usize, usize)> {
    if counts.len() < 3 {
        return None;
    }

    // Track the top 3 as (id, count)
    let mut bot = [(0, usize::MAX); 3];

    for (id, &count) in counts.iter().enumerate() {
        if count == 0 {
            continue;
        }

        if count < bot[0].1 {
            bot[2] = bot[1];
            bot[1] = bot[0];
            bot[0] = (id, count);
        } else if count < bot[1].1 {
            bot[2] = bot[1];
            bot[1] = (id, count);
        } else if count < bot[2].1 {
            bot[2] = (id, count);
        }
    }

    if bot[2].1 == usize::MAX {
        return None;
    }

    Some((bot[0].0, bot[1].0, bot[2].0))
}
