#!/usr/bin/env bash
# OS Lab - Practical Session 1
# Run: bash practical1.sh 2>&1 | tee output.txt
set -u
run() {
  printf '\n$'
  printf ' %q' "$@"
  printf '\n'
  "$@"
}
lab_dir=$(mktemp -d "${TMPDIR:-/tmp}/os-lab-1.XXXXXX") || exit 1
cd "$lab_dir" || exit 1
printf 'Working directory: %s\n' "$PWD"
run pwd
run ls
run mkdir LinuxLab
run cd LinuxLab
run touch file1.txt file2.txt
printf '%s\n' 'Welcome to Linux Lab' > file1.txt
run cat file1.txt
run cp file1.txt file3.txt
run mv file3.txt newfile.txt
run ls -l
run more newfile.txt
run head newfile.txt
run tail newfile.txt
run mkdir Test
run rmdir Test
run rm file2.txt
run cd ..
if command -v man >/dev/null 2>&1; then
  run env MANPAGER=cat PAGER=cat man ls
else
  printf '\nman unavailable; install man-db to view manuals.\n'
fi
run cd LinuxLab
run date
if command -v cal >/dev/null 2>&1; then run cal; else printf '\ncal unavailable (Ubuntu package: ncal).\n'; fi
run who
run whoami
run echo 'Welcome to Operating Systems Lab'
if [ -t 1 ] && [ -n "${TERM:-}" ]; then run clear; fi
set -o history
history -s 'pwd'
history -s 'ls'
history -s 'date'
run history
printf '%s\n' 'Welcome to Linux' 'Operating Systems Lab' 'Learning Linux Commands' > notes.txt
printf '%s\n' Mango Apple Orange Banana Apple > fruits.txt
printf '%s\n' 50 10 30 20 40 > numbers.txt
printf '%s\n' 'Ravi CSE' 'Priya AIML' 'Rahul CSE' 'Anjali ECE' 'Kiran AIML' > students.txt
run cat notes.txt
run wc notes.txt
run wc -l notes.txt
run wc -w notes.txt
run wc -c notes.txt
run sort fruits.txt
run sort -r fruits.txt
run sort -u fruits.txt
run sort -n numbers.txt
run grep CSE students.txt
run grep -n CSE students.txt
run grep -c CSE students.txt
run grep -v CSE students.txt
run find . -name '*.txt'
run find . -type f
run find . -type d
printf '\n$ date > output.txt\n$ whoami >> output.txt\n$ pwd >> output.txt\n'
date > output.txt
whoami >> output.txt
pwd >> output.txt
run cat output.txt
printf '\n$ ls | wc -l\n'
ls | wc -l
printf '\n$ cat fruits.txt | sort -u | head -n 3\n'
cat fruits.txt | sort -u | head -n 3
printf '\n$ grep "CSE" students.txt | wc -l\n'
grep 'CSE' students.txt | wc -l
printf '\n$ cat students.txt | grep "CSE" > cse_students.txt\n'
cat students.txt | grep 'CSE' > cse_students.txt
run cat cse_students.txt
printf '\n$ cat students.txt | grep "AIML" >> cse_students.txt\n'
cat students.txt | grep 'AIML' >> cse_students.txt
run cat cse_students.txt
printf '\nLab files retained in %s\n' "$PWD"
