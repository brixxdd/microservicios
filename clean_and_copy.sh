#!/bin/bash

# Script para limpiar texto con números de línea y barras invertidas
# y copiarlo al portapapeles
# Uso: ./clean_and_copy.sh < archivo.txt
# O: echo "texto" | ./clean_and_copy.sh

# Limpiar el texto
cleaned_text=$(cat | sed 's/^[[:space:]]*[0-9]\+[[:space:]]*//' | \
     sed 's/[[:space:]]*\\[[:space:]]*$//' | \
     sed 's/^[[:space:]]\+//' | \
     tr '\n' ' ' | \
     sed 's/[[:space:]]\+/ /g' | \
     sed 's/^[[:space:]]*//' | \
     sed 's/[[:space:]]*$//')

# Mostrar el resultado
echo "$cleaned_text"

# Copiar al portapapeles (requiere xclip)
if command -v xclip &> /dev/null; then
    echo "$cleaned_text" | xclip -selection clipboard
    echo "✅ Texto copiado al portapapeles"
elif command -v wl-copy &> /dev/null; then
    echo "$cleaned_text" | wl-copy
    echo "✅ Texto copiado al portapapeles (Wayland)"
else
    echo "⚠️  No se pudo copiar al portapapeles. Instala xclip: sudo dnf install xclip"
fi 