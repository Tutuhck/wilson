#!/bin/bash
# Detección e instalación de dependencias

DEPENDENCIAS=(
    "python3:Lenguaje Python 3"
    "sqlite3:Base de datos SQLite"
    "curl:Descargador HTTP"
    "git:Control de versiones"
    "nano:Editor de texto"
    "fzf:Buscador interactivo"
    "vlc:Reproductor multimedia"
    "yt-dlp:Descargador YouTube"
    "rofi:Lanzador de aplicaciones"
    "jq:Procesador JSON"
    "psutil:Monitor del sistema (Python)"
    "ollama:Modelos IA local"
    "gh:GitHub CLI"
)

scan() {
    echo "🔍 Escaneando dependencias..."
    echo ""
    local instaladas=0
    local faltantes=0
    
    for dep in "${DEPENDENCIAS[@]}"; do
        nombre="${dep%%:*}"
        desc="${dep##*:}"
        
        if command -v "$nombre" &> /dev/null; then
            echo "✓ $nombre - $desc"
            ((instaladas++))
        else
            echo "✗ $nombre - $desc [NO INSTALADA]"
            ((faltantes++))
        fi
    done
    
    echo ""
    echo "═════════════════════════════════════"
    echo "✓ Instaladas: $instaladas"
    echo "✗ Faltantes: $faltantes"
    echo "═════════════════════════════════════"
}

install() {
    echo "📦 Instalando dependencias recomendadas..."
    echo ""
    
    # Detectar gestor de paquetes
    if command -v apt &> /dev/null; then
        PKG_MANAGER="apt"
        INSTALL_CMD="sudo apt install -y"
    elif command -v dnf &> /dev/null; then
        PKG_MANAGER="dnf"
        INSTALL_CMD="sudo dnf install -y"
    elif command -v pacman &> /dev/null; then
        PKG_MANAGER="pacman"
        INSTALL_CMD="sudo pacman -S --noconfirm"
    else
        echo "⚠️  Gestor de paquetes no soportado"
        return
    fi
    
    echo "Usando: $PKG_MANAGER"
    echo ""
    
    # Instalar básicos
    echo "1️⃣  Instalando herramientas básicas..."
    $INSTALL_CMD python3 sqlite3 curl git nano fzf vlc rofi jq
    
    # Instalar yt-dlp
    if ! command -v yt-dlp &> /dev/null; then
        echo "2️⃣  Instalando yt-dlp..."
        pip3 install --user yt-dlp
    fi
    
    # Instalar psutil
    if ! python3 -c "import psutil" 2>/dev/null; then
        echo "3️⃣  Instalando psutil (Python)..."
        pip3 install --user psutil
    fi
    
    # Instalar gh-cli
    if ! command -v gh &> /dev/null; then
        echo "4️⃣  Instalando GitHub CLI..."
        if [ "$PKG_MANAGER" = "apt" ]; then
            curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
            echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages focal main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
            $INSTALL_CMD gh
        fi
    fi
    
    # Instalar ollama
    if ! command -v ollama &> /dev/null; then
        echo "5️⃣  Instalando Ollama (IA local)..."
        curl -fsSL https://ollama.ai/install.sh | sh
    fi
    
    echo ""
    echo "✅ Instalación completada"
    scan
}

case "${1:-}" in
    scan) scan ;;
    install) install ;;
    *) echo "Uso: wilson {scan|install}"; ;;
esac
