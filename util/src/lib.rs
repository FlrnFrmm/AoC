use anyhow::{Result, anyhow};
use std::str::FromStr;

pub struct Loader {
    input: String,
}

impl Loader {
    pub fn new(path: &str) -> Result<Self> {
        let input = std::fs::read_to_string(path)?;
        Ok(Self { input })
    }

    pub fn numbers<T: FromStr>(&self) -> Result<Vec<T>> {
        self.input
            .split_whitespace()
            .map(|num| num.parse::<T>().map_err(|_| anyhow!("!")))
            .collect()
    }

    pub fn lines(&self) -> Vec<String> {
        self.input
            .split('\n')
            .map(|line| line.to_string())
            .collect()
    }

    pub fn words(&self) -> Vec<String> {
        self.input
            .split_whitespace()
            .map(|word| word.to_string())
            .collect()
    }
}
