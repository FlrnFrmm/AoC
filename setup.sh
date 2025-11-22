#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <path> <year>"
    echo "Example: $0 ../ 2020"
    exit 1
fi

path="$1"
year="$2"

mkdir -p $path/AoC$year
cd $path/AoC$year

git init

cat "*/**.txt" > .gitignore
echo "# Advent of Code $year" > README.md

for day in {1..25}; do
    cargo new day$day --vcs none
    cd day$day
    cargo add anyhow
    cargo add --path ../../AoC/util
    cat > src/main.rs <<EOF
use util::Loader;

type Input = Vec<i32>;
type Output = i32;

fn main() -> anyhow::Result<()> {
    let input = Loader::new("example.txt")?.numbers::<i32>()?;
    // let input = Loader::new("input.txt")?.numbers::<i32>()?;

    println!("Part 1: {}", solve_one(&input));
    // println!("Part 2: {}", solve_two(&input));

    Ok(())
}

fn solve_one(input: &Input) -> Output {
    todo!()
}

fn solve_two(input: &Input) -> Output {
    todo!()
}
EOF
    touch {example,input}.txt
    cd ..
done
