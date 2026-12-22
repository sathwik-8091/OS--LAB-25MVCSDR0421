# Practical Session 2

**SATHWIK - 25MVCSDR0421**


## File Permissions, Process Commands and Shell Scripting

### Aim
To study Linux file permissions, ownership, process management and shell scripting.

### 1. File Permissions
Commands used:
- ls -l
- chmod
- chown
- umask

### 2. Process Management
Commands used:
- ps
- top
- kill
- jobs
- bg
- fg

### 3. Shell Scripting
Created a shell script to automate file management.

Program: file_management.sh

The script:
- Creates a Backup directory.
- Checks whether the directory exists.
- Copies all .txt files from Source.
- Counts the copied files.

### Execution
```bash
chmod +x file_management.sh
./file_management.sh
```

### Expected Output
```text
Backup directory created
Copied: Source/file1.txt
Copied: Source/file2.txt
Copied: Source/file3.txt
Total files copied: 3
```

