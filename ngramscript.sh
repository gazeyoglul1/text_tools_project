#!/bin/bash

# Creates n-grams

# Unigrams ranked by frequency:

tr -sc 'a-z' '\n' < leftclean.txt | sort | uniq -c | sort -rn > left_wordlist
grep -w -v -f sortedstoplist.txt left_wordlist > left_unigrams.txt

tr -sc 'a-z' '\n' < rightclean.txt | sort | uniq -c | sort -rn > right_wordlist
grep -w -v -f sortedstoplist.txt right_wordlist > right_unigrams.txt

paste left_unigrams.txt right_unigrams.txt > LRunigrams.txt

# Bigrams ranked by frequency:

tr -sc 'a-z' '\n' < leftclean.txt | awk -- 'prev!="" { print prev,$0; } { prev=$0; }' | sort | uniq -c | sort -nr > ranked_left_bigrams
grep -w -v -f sortedstoplist.txt ranked_left_bigrams > left_bigrams.txt

tr -sc 'a-z' '\n' < rightclean.txt | awk -- 'prev!="" { print prev,$0; } { prev=$0; }' |sort | uniq -c | sort -nr > ranked_right_bigrams
grep -w -v -f sortedstoplist.txt ranked_right_bigrams > right_bigrams.txt

paste left_bigrams.txt right_bigrams.txt > LRbigrams.txt

# Trigrams ranked by frequency:

tr -sc 'a-z' '\n' < leftclean.txt | awk -- 'first!=""&&second!="" { print first,second,$0; } { first=second; second=$0; }' | sort | uniq -c | sort -nr > ranked_left_trigrams


tr -sc 'a-z' '\n' < rightclean.txt | awk -- 'first!=""&&second!="" { print first,second,$0; } { first=second; second=$0; }' | sort | uniq -c | sort -nr > ranked_right_trigrams

paste ranked_left_trigrams ranked_right_trigrams > LRtrigrams.txt

# 4-grams ranked by frequency:

tr -sc 'a-z' '\n' < leftclean.txt | awk -- 'first!=""&&second!=""&&third!"" { print first,second,third,$0; } { first=second; second=third; third=$0; }' | sort | uniq -c | sort -nr > ranked_left_4grams

tr -sc 'a-z' '\n' < rightclean.txt | awk -- 'first!=""&&second!=""&&third!"" { print first,second,third,$0; } { first=second; second=third; third=$0; }' | sort | uniq -c | sort -nr > ranked_right_4grams

paste ranked_left_4grams ranked_right_4grams > LR4grams.txt

