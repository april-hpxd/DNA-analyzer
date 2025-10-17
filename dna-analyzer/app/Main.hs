module Main where

import DNA
import Analysis
import Utils
import Text.Printf (printf)

main :: IO ()
main = do
  putStrLn "DNA Sequence Analyzer"
  putStrLn "Reading data/sample.fasta..."
  sequences <- readFasta "data/sample.fasta"

  mapM_ analyzeSequence sequences

analyzeSequence :: (String, DNA) -> IO ()
analyzeSequence (header, dna) = do
  putStrLn $ "\n> " ++ header
  putStrLn $ "Length: " ++ show (length (toString dna))
  printf "GC-content: %.2f%%\n" (gcContent dna)
  putStrLn "Base counts:"
  mapM_ (\(b, n) -> putStrLn $ "  " ++ [b] ++ ": " ++ show n) (countBases dna)

  putStrLn "Reverse complement (first 50 bases):"
  putStrLn $ take 50 (toString (reverseComplement dna)) ++ "..."

  putStrLn "Enter a motif to search (or press Enter to skip):"
  motif <- getLine
  if null motif
     then putStrLn "Skipping motif search."
     else do
       let positions = findMotifPositions dna motif
       if null positions
          then putStrLn "Motif not found."
          else putStrLn $ "Motif found at positions: " ++ show positions
