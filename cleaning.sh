#!/bin/bash

#data cleaning
#removes user tags, removes punctuation, makes lower case, removes emojis



sed -e 's/@[^[:space:]]*//g' rightunclean.txt| sed 's/[[:punct:]]/ /g'| tr [A-Z] [a-z]| iconv -c -f UTF-8 -t ASCII| sed '/^$/d'| tr -s ‘ ‘ > rightclean.txt

sed -e 's/@[^[:space:]]*//g' leftnotclean.txt| sed 's/[[:punct:]]/ /g'| tr [A-Z] [a-z]| iconv -c -f UTF-8 -t ASCII| sed '/^$/d'| tr -s ‘ ‘  > leftclean.txt

