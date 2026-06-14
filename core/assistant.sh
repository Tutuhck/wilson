#!/bin/bash
# Gestión de IA local (ollama) bajo demanda

MODEL="qwen2:0.5b"
PID_FILE="$HOME/.wilson/data/ollama.pid"

start_ollama() {
    if ! pgrep -f "ollama serve" > /dev/null; then
        ollama serve > /dev/null 2>&1 &
        echo $! > "$PID_FILE"
        sleep 2
    fi
}

stop_ollama() {
    if [ -f "$PID_FILE" ]; then
        kill "$(cat "$PID_FILE")" 2>/dev/null
        rm "$PID_FILE"
    fi
    pkill -f "ollama serve" 2>/dev/null
}

case "${1:-}" in
    start)
        start_ollama
        echo "✓ IA local iniciada ($MODEL)"
        ;;
    stop)
        stop_ollama
        echo "✓ IA local detenida"
        ;;
    status)
        if pgrep -f "ollama serve" > /dev/null; then
            echo "Activa ($MODEL)"
        else
            echo "Inactiva"
        fi
        ;;
    ask)
        shift
        start_ollama
        echo -e "\033[0;36m🤖 WILSON:\033[0m"
        ollama run "$MODEL" "Eres WILSON, asistente de Linux. Responde en español, máximo 3 líneas. $*" 2>/dev/null
        # Autoapagado tras 30 segundos de inactividad (opcional)
        (sleep 30; if ! pgrep -f "ollama run" > /dev/null; then stop_ollama; fi) &
        ;;
    chat)
        start_ollama
        echo "╔══════════════════════════════════════════════╗"
        echo "║   WILSON Chat | $MODEL            ║"
        echo "║   Escribe /exit para salir, /stop para apagar IA║"
        echo "╚══════════════════════════════════════════════╝"
        while true; do
            echo -ne "\033[0;32m▶ \033[0m"
            read -r q
            case "$q" in
                /exit) break ;;
                /stop) stop_ollama; echo "IA detenida."; break ;;
                *) ollama run "$MODEL" "Eres WILSON asistente Linux. Responde español, 3 líneas máximo. $q" 2>/dev/null ;;
            esac
            echo ""
        done
        ;;
    *)
        echo "Uso: wilson assistant {start|stop|status|ask|chat}"
        ;;
esac
