#!/usr/bin/env bash
set -e

# Compile the lexer from problem2_2.l into an executable named 'lexer'
lex problem2_2.l
gcc -o lexer lex.yy.c -ll
# lex파일 생성

echo "[OK] Built lexer: ./lexer"
echo "Usage:"
echo "  ./lexer < ~/work/Project_1/mat_mul.c > tokens.out"
