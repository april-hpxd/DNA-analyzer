# 🧬 DNA Sequence Analyzer (Haskell)

A command-line tool to analyze DNA sequences from FASTA files.  
It calculates GC content, nucleotide composition, and can find motif positions.

---

## Features
- Reads `.fasta` files
- Calculates **GC-content**
- Counts **A/T/G/C** frequencies
- Finds **motif occurrences**
- Computes **reverse complement**

---

## How to Run

### 1️ Install Stack
```bash
curl -sSL https://get.haskellstack.org/ | sh

stack clean
stack build
stack run

