module Analysis
  ( gcContent
  , countBases
  , findMotifPositions
  ) where

import DNA
import Data.List (isPrefixOf)

-- Compute GC content as percentage
gcContent :: DNA -> Double
gcContent (DNA s) =
  let total = fromIntegral (length s)
      gc = fromIntegral (length [x | x <- s, x `elem` "GC"])
  in if total == 0 then 0 else (gc / total) * 100

-- Count occurrences of each base
countBases :: DNA -> [(Char, Int)]
countBases (DNA s) =
  [ ('A', count 'A'), ('T', count 'T')
  , ('G', count 'G'), ('C', count 'C') ]
  where count c = length (filter (== c) s)

-- Find all positions of a motif (1-based index)
findMotifPositions :: DNA -> String -> [Int]
findMotifPositions (DNA s) motif =
  [ i + 1 | i <- [0 .. length s - length motif], take (length motif) (drop i s) == motif ]
