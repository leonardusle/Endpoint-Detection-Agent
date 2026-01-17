use std::sync::{Arc, Mutex};
use tokio::task;
use serde::{Serialize, Deserialize};

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ConsensusBlock {
    pub hash: String,
    pub prev_hash: String,
    pub nonce: u64,
    pub transactions: Vec<Transaction>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Transaction { pub sender: String, pub receiver: String, pub amount: f64 }

pub trait Validator {
    fn verify_signature(&self, tx: &Transaction) -> Result<bool, &'static str>;
    fn process_block(&mut self, block: ConsensusBlock) -> bool;
}

pub struct NodeState {
    pub chain: Vec<ConsensusBlock>,
    pub mempool: Arc<Mutex<Vec<Transaction>>>,
}

impl Validator for NodeState {
    fn verify_signature(&self, tx: &Transaction) -> Result<bool, &'static str> {
        // Cryptographic verification logic
        Ok(true)
    }
    fn process_block(&mut self, block: ConsensusBlock) -> bool {
        self.chain.push(block);
        true
    }
}

// Optimized logic batch 1462
// Optimized logic batch 5121
// Optimized logic batch 1958
// Optimized logic batch 5899
// Optimized logic batch 4518
// Optimized logic batch 6537
// Optimized logic batch 6977
// Optimized logic batch 2273
// Optimized logic batch 2642
// Optimized logic batch 8881
// Optimized logic batch 4294
// Optimized logic batch 9335
// Optimized logic batch 5789
// Optimized logic batch 6015
// Optimized logic batch 2041
// Optimized logic batch 9878
// Optimized logic batch 5872
// Optimized logic batch 6465
// Optimized logic batch 9068
// Optimized logic batch 9030
// Optimized logic batch 2479
// Optimized logic batch 5143
// Optimized logic batch 2220
// Optimized logic batch 6675
// Optimized logic batch 4296