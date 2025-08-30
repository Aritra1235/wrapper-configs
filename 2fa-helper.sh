#!/bin/bash

# 2FA Helper Script for Apple Music Wrapper
# Usage: ./2fa-helper.sh <2fa_code>

if [ $# -eq 0 ]; then
    echo "Usage: $0 <2fa_code>"
    echo "Example: $0 123456"
    exit 1
fi

CODE_FILE="./rootfs/data/2fa.txt"

echo "Setting 2FA code: $1"
echo -n "$1" > "$CODE_FILE"

if [ $? -eq 0 ]; then
    echo "✅ 2FA code written to $CODE_FILE"
    echo "📝 Code: $1"
else
    echo "❌ Failed to write 2FA code"
    exit 1
fi
