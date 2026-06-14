#!/bin/bash
# Gestor de snippets de comandos frecuentes
WILSON_DIR="$HOME/.wilson"
SNIPPETS_DB="$WILSON_DIR/data/snippets.db"

mkdir -p "$WILSON_DIR/data"

# Inicializar BD si no existe
if [ ! -f "$SNIPPETS_DB" ]; then
    sqlite3 "$SNIPPETS_DB" "CREATE TABLE snippets (id INTEGER PRIMARY KEY, nombre TEXT UNIQUE, comando TEXT, descripcion TEXT);"
fi

case "${1:-}" in
    add|save)
        echo -n "Nombre del snippet: "
        read -r nombre
        echo -n "Comando: "
        read -r comando
        echo -n "Descripción (opcional): "
        read -r desc
        sqlite3 "$SNIPPETS_DB" "INSERT OR REPLACE INTO snippets (nombre, comando, descripcion) VALUES ('$nombre', '$comando', '$desc');"
        echo "✓ Snippet '$nombre' guardado"
        ;;
    list)
        echo "📦 Tus snippets:"
        sqlite3 "$SNIPPETS_DB" "SELECT nombre, descripcion FROM snippets;" | column -t -s '|'
        ;;
    run)
        if [ -n "$2" ]; then
            cmd=$(sqlite3 "$SNIPPETS_DB" "SELECT comando FROM snippets WHERE nombre='$2' LIMIT 1;")
            if [ -n "$cmd" ]; then
                echo "▶ Ejecutando: $cmd"
                eval "$cmd"
            else
                echo "Snippet no encontrado"
            fi
        fi
        ;;
    remove|delete)
        if [ -n "$2" ]; then
            sqlite3 "$SNIPPETS_DB" "DELETE FROM snippets WHERE nombre='$2';"
            echo "✓ Snippet '$2' eliminado"
        fi
        ;;
    *)
        echo "Uso: wilson snippets {add|list|run NOMBRE|remove NOMBRE}"
        ;;
esac
