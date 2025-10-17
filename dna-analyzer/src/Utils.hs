module Utils
  ( readFasta
  ) where

import DNA

-- Read a FASTA file and return list of (header, DNA)
readFasta :: FilePath -> IO [(String, DNA)]
readFasta path = do
  content <- readFile path
  let ls = lines content
      entries = parseFasta ls
  return entries

parseFasta :: [String] -> [(String, DNA)]
parseFasta [] = []
parseFasta (l:ls)
  | null l = parseFasta ls
  | head l == '>' =
      let header = drop 1 l
          seqLines = takeWhile (\x -> not (null x) && head x /= '>') ls
          rest = dropWhile (\x -> not (null x) && head x /= '>') ls
      in (header, fromString (concat seqLines)) : parseFasta rest
  | otherwise = parseFasta ls
