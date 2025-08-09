#!/bin/bash

# Script que lee del portapapeles, limpia el texto y lo copia de vuelta
# Uso: ./clean_clipboard.sh

# Verificar si xclip está instalado
if ! command -v xclip &> /dev/null; then
    echo "❌ xclip no está instalado. Instálalo con: sudo dnf install xclip"
    exit 1
fi

# Leer del portapapeles
clipboard_content=$(xclip -o -selection clipboard)

# Mostrar contenido original
echo "📋 Contenido original del portapapeles:"
echo "$clipboard_content"
echo ""

# Limpiar el texto
cleaned_text=$(echo "$clipboard_content" | sed 's/^[[:space:]]*[0-9]\+[[:space:]]*//' | \
     sed 's/[[:space:]]*\\[[:space:]]*$//' | \
     sed 's/^[[:space:]]\+//' | \
     tr '\n' ' ' | \
     sed 's/[[:space:]]\+/ /g' | \
     sed 's/^[[:space:]]*//' | \
     sed 's/[[:space:]]*$//')

# Mostrar resultado
echo "✨ Texto limpio:"
echo "$cleaned_text"
echo ""

# Copiar de vuelta al portapapeles
echo "$cleaned_text" | xclip -selection clipboard

echo "✅ Texto limpio copiado al portapapeles"
echo "📋 Ahora puedes pegar (Ctrl+V) el texto limpio" 