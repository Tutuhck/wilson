#!/bin/bash
# Notas rápidas en Markdown
WILSON_DIR="$HOME/.wilson"
NOTES_DIR="$WILSON_DIR/data/notas"

mkdir -p "$NOTES_DIR"

case "${1:-}" in
    new|add)
        nombre="$(date +%Y%m%d_%H%M%S).md"
        $EDITOR "$NOTES_DIR/$nombre"
        echo "✓ Nota guardada en $nombre"
        ;;
    list)
        echo "📝 Tus notas:"
        ls -1 "$NOTES_DIR" 2>/dev/null | sed 's/.md$//' | nl
        ;;
    view)
        if [ -n "$2" ]; then
            archivo=$(ls "$NOTES_DIR" | sed -n "${2}p")
            [ -n "$archivo" ] && cat "$NOTES_DIR/$archivo" | less
        fi
        ;;
    search)
        if [ -n "$2" ]; then
            grep -r "$2" "$NOTES_DIR" --include="*.md" | head -20
        fi
        ;;
    *)
        echo "Uso: wilson notes {new|list|view N|search TEXTO}"
        ;;
esac
