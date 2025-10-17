module DNA
  ( DNA(..)
  , fromString
  , toString
  , complement
  , reverseComplement
  ) where

import Data.Char (toUpper)

newtype DNA = DNA { getSeq :: String } deriving (Show, Eq)

-- Create a DNA sequence ensuring only valid nucleotides
fromString :: String -> DNA
fromString xs = DNA [toUpper x | x <- xs, x `elem` "ATGC"]

toString :: DNA -> String
toString (DNA s) = s

-- Complement base
complementBase :: Char -> Char
complementBase 'A' = 'T'
complementBase 'T' = 'A'
complementBase 'G' = 'C'
complementBase 'C' = 'G'
complementBase x   = x

-- Complement a whole DNA sequence
complement :: DNA -> DNA
complement (DNA s) = DNA (map complementBase s)

-- Reverse complement, second strand
reverseComplement :: DNA -> DNA
reverseComplement (DNA s) = DNA (reverse (map complementBase s))
