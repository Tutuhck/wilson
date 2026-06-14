#!/bin/bash
# Temporizador y cronómetro simple

case "${1:-}" in
    -t|--timer)
        minutos=${2:-1}
        segundos=$((minutos * 60))
        echo "⏳ Temporizador: $minutos minuto(s)"
        while [ $segundos -gt 0 ]; do
            echo -ne "\r⏱️  $((segundos / 60))m $((segundos % 60))s  "
            sleep 1
            ((segundos--))
        done
        echo -e "\n🔔 ¡Tiempo!"
        (speaker-test -t sine -f 1000 -l 1 2>/dev/null || echo '\a') &
        ;;
    -c|--chrono)
        echo "⏱️  Cronómetro (Ctrl+C para parar)"
        segundos=0
        while true; do
            echo -ne "\r⏱️  $((segundos / 3600))h $((($segundos % 3600) / 60))m $((segundos % 60))s  "
            sleep 1
            ((segundos++))
        done
        ;;
    *)
        echo "Uso: wilson timer {-t MINUTOS | -c}"
        echo "  -t N    Temporizador de N minutos"
        echo "  -c      Cronómetro (Ctrl+C para parar)"
        ;;
esac
