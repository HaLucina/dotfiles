#![allow(unused_imports)]
#![allow(unused_variables)]
#![allow(dead_code)]

use rust_scripts::prelude::*;

fn main() -> Result<()> {

    let massage = "Rust scripting environment is working!";

    println!("{massage}");

    let current_dir = env::current_dir()?;
    println!("Current directory: {}", current_dir.display());

    Ok(())
}
