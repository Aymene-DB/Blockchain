import hashlib
import time
from datetime import datetime

class Block:
    def __init__(self, index, timestamp, data, previous_hash, nonce=0):
        self.index = index
        self.timestamp = timestamp
        self.data = data
        self.previous_hash = previous_hash
        self.nonce = nonce
        self.hash = self.compute_hash()
    def compute_hash(self):
        s = f"{self.index}{self.timestamp}{self.data}{self.previous_hash}{self.nonce}"
        return hashlib.sha256(s.encode()).hexdigest()
    def __repr__(self):
        return f"Block(index={self.index}, hash={self.hash[:16]}..., nonce={self.nonce})"

class Blockchain:
    def __init__(self, difficulty=2):
        self.chain = []
        self.difficulty = difficulty
        self.create_genesis_block()
    def create_genesis_block(self):
        g = Block(0, str(datetime.utcnow()), "Genesis Block", "0")
        g = self.proof_of_work(g)
        self.chain.append(g)
    @property
    def last_block(self):
        return self.chain[-1]
    def add_block(self, data):
        b = Block(len(self.chain), str(datetime.utcnow()), data, self.last_block.hash)
        b = self.proof_of_work(b)
        self.chain.append(b)
        return b
    def proof_of_work(self, block):
        prefix = "0" * self.difficulty
        start = time.time()
        attempts = 0
        while not block.hash.startswith(prefix):
            block.nonce += 1
            attempts += 1
            block.hash = block.compute_hash()
        block.mining_time = time.time() - start
        block.mining_attempts = attempts
        return block
    def is_chain_valid(self):
        prefix = "0" * self.difficulty
        for i in range(1, len(self.chain)):
            current = self.chain[i]
            prev = self.chain[i-1]
            if current.previous_hash != prev.hash:
                return False
            if current.compute_hash() != current.hash:
                return False
            if not current.hash.startswith(prefix):
                return False
        if not self.chain[0].hash.startswith(prefix):
            return False
        return True
    def tamper_with_block(self, index, new_data):
        if 0 <= index < len(self.chain):
            self.chain[index].data = new_data
            return True
        return False
    def average_nonce(self):
        total = sum(getattr(b, "mining_attempts", 0) for b in self.chain)
        return total / len(self.chain)
    def print_chain(self):
        for b in self.chain:
            print(b)
            print(f"  time={getattr(b,'mining_time',None):.4f}s attempts={getattr(b,'mining_attempts',None)}")

if __name__ == "__main__":
    bc = Blockchain(difficulty=2)
    bc.print_chain()
    for i in range(1,4):
        data = f"Tx {i}: Alice -> Bob {i*10}"
        b = bc.add_block(data)
        print(f"Mined {b.index} hash={b.hash} attempts={b.mining_attempts} time={b.mining_time:.4f}s")
    print("Chain valid:", bc.is_chain_valid())
    bc.tamper_with_block(2, "Tx 2: Alice -> Mallory 1000000")
    print("Chain valid after tamper:", bc.is_chain_valid())
    bc.print_chain()
    print("Average attempts:", f"{bc.average_nonce():.2f}")