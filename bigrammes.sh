#!/bin/bash

nb=${2:-25}

bash prepare.sh "$1" | grep -v '^$' > mots_bigrammes.txt
sed '$d' mots_bigrammes.txt > mots_debut.txt
sed '1d' mots_bigrammes.txt > mots_fin.txt
paste -d ' ' mots_debut.txt mots_fin.txt | sort | uniq -c | sort -nr | head -n "$nb"