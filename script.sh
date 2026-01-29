#!/bin/bash

rm -rf fol_1 fol_2

mkdir -p fol_1 fol_2    # -p = no error if already exists

touch fol_1/1_1.txt fol_1/1_2.txt fol_1/1_3.txt
touch fol_2/2_1.txt fol_2/2_2.txt fol_2/2_3.txt

# Files ending _1.txt and _3.txt → only owner can read/write (chmod 600)
chmod 600 fol_1/*_1.txt fol_1/*_3.txt 2>/dev/null || true
chmod 600 fol_2/*_1.txt fol_2/*_3.txt 2>/dev/null || true

# Files ending _2.txt → everyone can read/write/execute (chmod 777)
chmod 777 fol_1/*_2.txt fol_2/*_2.txt 2>/dev/null || true

echo "Job completed"