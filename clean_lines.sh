#!/bin/bash

# Script para limpiar texto con números de línea y barras invertidas
# Uso: ./clean_lines.sh < archivo.txt
# O: echo "texto" | ./clean_lines.sh

cat | sed 's/^[[:space:]]*[0-9]\+[[:space:]]*//' | \
     sed 's/[[:space:]]*\\[[:space:]]*$//' | \
     sed 's/^[[:space:]]\+//' | \
     tr '\n' ' ' | \
     sed 's/[[:space:]]\+/ /g' | \
     sed 's/^[[:space:]]*//' | \
     sed 's/[[:space:]]*$//' 