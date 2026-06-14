# Estructura del proyecto

```
wilson/
├── .gitignore              # Archivos a ignorar en Git
├── .env.example            # Variables de entorno ejemplo
├── LICENSE                 # Licencia MIT
├── README.md               # Documentación principal
├── CHANGELOG.md            # Historial de cambios
├── CONTRIBUTORS.md         # Lista de contribuidores
├── CONTRIBUTING.md         # Guía para contribuir
├── INSTALLATION.md         # Especificaciones técnicas
├── TROUBLESHOOTING.md      # Solución de problemas
├── install.sh              # Script de instalación
├── PROJECT_STRUCTURE.md    # Este archivo
├──
core/                       # Código principal
│   ├── wilson              # Script CLI principal (ejecutable)
│   ├── aquarium.py         # Acuario virtual (Python 3)
│   ├── dashboard.py        # Monitor de sistema (Python 3)
│   ├── assistant.sh        # Gestor IA local (Bash)
│   └── utils.sh            # Funciones comunes (Bash)
├──
data/                       # Datos y configuración
│   ├── schema.sql          # Esquema de BD SQLite
│   ├── wilson.db           # Base de datos principal (generada)
│   ├── snippets.db         # BD de snippets (generada)
│   ├── github_repos.db     # BD de repos GitHub (generada)
│   ├── notas/              # Carpeta de notas Markdown
│   └── knowledge/          # Base de conocimiento personalizada
│       ├── linux_basico.txt
│       ├── git_github.txt
│       └── python_avanzado.txt
├──
modules/                    # Módulos extensibles
│   ├── youtube.sh          # Descarga/reproduce YouTube
│   ├── library.py          # Gestor de biblioteca
│   ├── github.sh           # Integración GitHub
│   ├── notes.sh            # Gestor de notas
│   ├── timer.sh            # Temporizador/cronómetro
│   ├── snippets.sh         # Almacén de snippets
│   └── scan_install.sh     # Escaneo e instalación
├──
ui/                         # Interfaz de usuario
│   ├── rofi_config.rasi    # Configuración Rofi (menú)
│   └── conkyrc             # Panel Conky (dashboard)
└── backups/                # Respaldos (se crean automáticamente)
    └── YYYYMMDD_HHMMSS/   # Backup con timestamp
        ├── wilson.db
        └── knowledge/
```

## Flujo de ejecución

```
wilson [comando] [opciones]
    │
    ├── core/wilson (router principal)
    │    │
    │    ├── aquarium → core/aquarium.py
    │    ├── dashboard → core/dashboard.py
    │    ├── assistant → core/assistant.sh
    │    ├── youtube → modules/youtube.sh
    │    ├── library → modules/library.py
    │    ├── notes → modules/notes.sh
    │    ├── timer → modules/timer.sh
    │    ├── snippets → modules/snippets.sh
    │    ├── github → modules/github.sh
    │    ├── scan/install → modules/scan_install.sh
    │    └── menu → core/utils.sh (Rofi)
    │
    └── data/ (lectura/escritura)
         ├── wilson.db (SQLite)
         ├── notas/ (Markdown)
         └── knowledge/ (archivos txt)
```

## Dependencias entre módulos

```
wilson (CLI)
    ├── core/aquarium.py
    │    └── sqlite3, curses
    ├── core/dashboard.py
    │    └── psutil, os, time
    ├── core/assistant.sh
    │    └── ollama
    ├── modules/youtube.sh
    │    └── yt-dlp, fzf, vlc
    ├── modules/library.py
    │    └── sqlite3
    ├── modules/github.sh
    │    └── gh, jq
    └── modules/scan_install.sh
         └── apt/dnf/pacman, pip3
```

## Variables globales

```bash
# core/wilson
WILSON_DIR="$HOME/.wilson"
DB="$WILSON_DIR/data/wilson.db"

# core/assistant.sh
MODEL="qwen2:0.5b"
PID_FILE="$WILSON_DIR/data/ollama.pid"

# modules/notes.sh
NOTES_DIR="$WILSON_DIR/data/notas"

# modules/snippets.sh
SNIPPETS_DB="$WILSON_DIR/data/snippets.db"
```

## Tabla de relaciones de base de datos

```
estado
    ├── dia: INT
    ├── hambre: INT (0-100)
    ├── suciedad: INT (0-100)
    └── puntos: INT

criaturas
    ├── id: INT PK
    ├── tipo: TEXT
    ├── nombre: TEXT
    ├── especie: TEXT
    ├── emoji: TEXT
    ├── x: INT (posición)
    ├── y: INT (posición)
    ├── dir: INT (dirección)
    ├── vel: INT (velocidad)
    └── color: TEXT

logros
    ├── id: TEXT PK
    ├── nombre: TEXT
    ├── descripcion: TEXT
    ├── conseguido: INT (0/1)
    ├── progreso: INT
    └── meta: INT

libros
    ├── id: INT PK
    ├── titulo: TEXT
    ├── autor: TEXT
    ├── categoria: TEXT
    ├── estado: TEXT (pending/reading/finished)
    └── progreso: INT (0-100)

github_repos
    ├── full_name: TEXT PK
    ├── stars: INT
    ├── descripcion: TEXT
    ├── lenguaje: TEXT
    └── url: TEXT
```

## Flujo de configuración inicial

```
install.sh
    ├── Crear directorios
    ├── Copiar archivos
    ├── Configurar permisos
    ├── Inicializar BD (schema.sql)
    ├── Crear enlace simbólico
    ├── Ejecutar escaneo de dependencias
    └── Sugerencias finales
```

---

**Generado el**: 2026-06-14
**Versión**: 2.0.0
