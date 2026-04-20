#!/bin/bash

files_total=$(command ls -1 | wc -l) 
printf "The total files and directories is: %d\n" "$files_total"
dirs=$(find . -maxdepth 1 -type d ! -name ".*" -o -type l ! -name ".*" | xargs)
dir_num=$(echo $dirs | wc -w) 

printf "The number of directies: %d\n" "$dir_num" 
printf "The number of files: %d\n" "$(( files_total - dir_num ))" 
