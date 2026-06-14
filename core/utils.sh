#!/bin/bash
# Funciones comunes y menú Rofi

WILSON_DIR="$HOME/.wilson"

entorno() {
    case "$1" in
        on)
            # Activar efectos visuales (Compiz, Conky)
            if command -v compiz >/dev/null; then
                compiz --replace &
            fi
            if command -v conky >/dev/null && [ -f "$WILSON_DIR/ui/conkyrc" ]; then
                pkill conky
                conky -c "$WILSON_DIR/ui/conkyrc" -d
            fi
            gsettings set org.mate.interface gtk-theme 'Mint-Y-Dark-Teal' 2>/dev/null
            echo "✅ Entorno visual activado (Compiz + Conky)"
            ;;
        off)
            pkill compiz
            pkill conky
            # Restaurar tema por defecto
            gsettings set org.mate.interface gtk-theme 'Mint-Y-Dark' 2>/dev/null
            echo "✅ Entorno visual desactivado"
            ;;
        *)
            echo "Uso: wilson on|off"
            ;;
    esac
}

menu() {
    # Generar opciones dinámicas a partir de los comandos disponibles
    opts=$(cat <<EOF
🎬 Acuario
📊 Dashboard
🎵 YouTube Video
🎧 YouTube Audio
🤖 IA Chat
📚 Biblioteca
📝 Nueva nota
⏰ Temporizador
📦 Snippets
🐙 GitHub
🔍 Escanear sistema
⚙️ Instalar dependencias
💾 Backup
🖥️ Entorno ON
🖥️ Entorno OFF
EOF
)
    choice=$(echo "$opts" | rofi -dmenu -theme "$WILSON_DIR/ui/rofi_config.rasi" -p "WILSON" 2>/dev/null)
    case "$choice" in
        "🎬 Acuario") wilson aquarium ;;
        "📊 Dashboard") wilson dashboard ;;
        "🎵 YouTube Video") read -p "Buscar: " q; wilson youtube "$q" ;;
        "🎧 YouTube Audio") read -p "Buscar: " q; wilson youtube --audio "$q" ;;
        "🤖 IA Chat") wilson assistant chat ;;
        "📚 Biblioteca") wilson library list; read -p "Enter..." ;;
        "📝 Nueva nota") wilson notes new ;;
        "⏰ Temporizador") read -p "Minutos: " m; wilson timer -t "$m" ;;
        "📦 Snippets") wilson snippets list ;;
        "🐙 GitHub") wilson github library ;;
        "🔍 Escanear sistema") wilson scan ;;
        "⚙️ Instalar dependencias") wilson install ;;
        "💾 Backup") wilson backup ;;
        "🖥️ Entorno ON") wilson on ;;
        "🖥️ Entorno OFF") wilson off ;;
    esac
}

# Si se ejecuta directamente
case "${1:-}" in
    entorno) entorno "$2" ;;
    menu) menu ;;
    *) echo "Uso: utils {entorno|menu}" ;;
esac
