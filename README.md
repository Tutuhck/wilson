# WILSON 2.0 - Asistente Personal Modular

![Wilson Badge](https://img.shields.io/badge/WILSON-2.0-00F0F0?style=flat-square&logo=terminal)
![Bash](https://img.shields.io/badge/Bash-5.1+-green)
![Python](https://img.shields.io/badge/Python-3.8+-blue)
![License](https://img.shields.io/badge/License-MIT-yellow)

## 📋 Descripción

**WILSON 2.0** es un asistente personal modular, eficiente y preparado para el futuro. Combina utilidades CLI, acuario interactivo, IA local, gestión de conocimiento y más en una experiencia integrada.

### ✨ Características principales

- 🎬 **Acuario virtual** - Mascota digital con SQLite persistente
- 📊 **Dashboard** - Monitor de recursos en tiempo real (CPU, RAM, Disco)
- 🎵 **YouTube** - Descarga y reproduce vídeos/audio con fzf + VLC
- 🤖 **IA Local** - Ollama integrado para chat/consultas
- 📚 **Biblioteca** - Gestor de libros y lectura
- 📝 **Notas** - Notas rápidas en Markdown
- ⏰ **Timer** - Temporizador y cronómetro
- 📦 **Snippets** - Guardar y ejecutar comandos frecuentes
- 🐙 **GitHub** - Búsqueda y gestión de repositorios
- 🔍 **Base de Conocimiento** - Sistema de aprendizaje personalizado
- 💾 **Backup** - Respalda automáticamente tu base de datos
- 🎨 **UI Personalizable** - Rofi + Conky integrados

---

## 🚀 Instalación rápida

### 1. Clonar el repositorio

```bash
git clone https://github.com/Tutuhck/wilson.git
cd wilson
git checkout feature/wilson-2.0
```

### 2. Ejecutar script de instalación

```bash
bash install.sh
```

Esto:
- ✅ Crea la estructura `~/.wilson/`
- ✅ Instala dependencias del sistema
- ✅ Inicializa la base de datos SQLite
- ✅ Enlaza el comando `wilson` a `/usr/local/bin/`

### 3. Verificar instalación

```bash
wilson help
wilson scan
```

---

## 📖 Guía de uso

### Comandos principales

```bash
wilson aquarium          # Lanzar acuario interactivo
wilson dashboard         # Monitor de sistema
wilson youtube "query"   # Buscar y reproducir YouTube
wilson youtube -a "song" # Reproducir solo audio
wilson assistant chat    # Chat con IA local
wilson library list      # Ver tu biblioteca
wilson notes new         # Crear nueva nota
wilson timer -t 25       # Pomodoro (25 minutos)
wilson snippets list     # Ver comandos guardados
wilson github search "repo" # Buscar en GitHub
wilson learn linux       # Ver base de conocimiento
wilson menu              # Menú gráfico (Rofi)
```

### Acuario interactivo

Controles:
- `[F]` - Alimentar criatura
- `[C]` - Limpiar pecera
- `[A]` - Añadir nueva criatura
- `[L]` - Ver logros
- `[T]` - Tienda (comprar decoraciones)
- `[Q]` - Salir

### Gestor de base de datos

```bash
# Ver estado
sqlite3 ~/.wilson/data/wilson.db "SELECT * FROM estado;"

# Ver criaturas
sqlite3 ~/.wilson/data/wilson.db "SELECT nombre, especie, emoji FROM criaturas;"

# Ver logros
sqlite3 ~/.wilson/data/wilson.db "SELECT nombre, conseguido FROM logros;"
```

---

## 📁 Estructura de carpetas

```
~/.wilson/
├── core/
│   ├── wilson                 # Script principal CLI
│   ├── aquarium.py            # Acuario con curses
│   ├── dashboard.py           # Monitor de sistema
│   ├── assistant.sh           # Gestor IA local
│   └── utils.sh               # Funciones comunes
├── data/
│   ├── wilson.db              # Base de datos SQLite
│   ├── schema.sql             # Esquema inicial
│   ├── knowledge/             # Base de conocimiento (temas)
│   ├── notas/                 # Archivos Markdown
│   └── snippets.db            # DB de comandos
├── modules/
│   ├── youtube.sh
│   ├── library.py
│   ├── github.sh
│   ├── notes.sh
│   ├── timer.sh
│   ├── snippets.sh
│   └── scan_install.sh
├── ui/
│   ├── rofi_config.rasi       # Configuración Rofi
│   └── conkyrc                # Panel Conky
└── backups/                   # Respaldos automáticos
```

---

## 🔧 Configuración

### Variables de entorno

```bash
# En ~/.bashrc o ~/.zshrc
export WILSON_DIR="$HOME/.wilson"
export EDITOR="nano"  # Tu editor preferido para notas
```

### Personalizar temas Rofi

Edita `~/.wilson/ui/rofi_config.rasi` para cambiar colores y estilos.

### Agregar temas a la base de conocimiento

```bash
# Crear un nuevo tema
echo "Contenido sobre Linux" > ~/.wilson/data/knowledge/linux.txt

# Consultarlo
wilson learn linux
```

---

## 🤖 IA Local con Ollama

### Instalación de Ollama

```bash
curl -fsSL https://ollama.ai/install.sh | sh
ollama pull qwen2:0.5b  # Modelo recomendado (ligero)
```

### Uso

```bash
# Chat interactivo
wilson assistant chat

# Pregunta rápida
wilson assistant ask "¿Qué es Linux?"

# Ver estado
wilson assistant status
```

---

## 📊 Base de datos SQLite

### Tablas disponibles

```sql
-- Estado del acuario
SELECT * FROM estado;

-- Criaturas
SELECT * FROM criaturas;

-- Logros
SELECT * FROM logros;

-- Biblioteca
SELECT * FROM libros;

-- Repositorios GitHub guardados
SELECT * FROM github_repos;
```

---

## ⚙️ Dependencias

### Obligatorias
- `python3` - Lenguaje de programación
- `sqlite3` - Base de datos
- `bash` - Shell de comandos

### Recomendadas
- `curl` - Descargas HTTP
- `fzf` - Búsqueda interactiva
- `vlc` - Reproductor multimedia
- `yt-dlp` - Descarga YouTube
- `rofi` - Lanzador gráfico
- `jq` - Procesador JSON
- `psutil` (Python) - Monitor del sistema
- `ollama` - IA local
- `gh` - GitHub CLI

### Instalar todas

```bash
wilson scan      # Ver qué falta
wilson install   # Instalar automáticamente
```

---

## 🎯 Roadmap futuro

- [ ] Sincronización en la nube
- [ ] API REST para extensiones
- [ ] Tema dark/light configurable
- [ ] Soporte para múltiples usuarios
- [ ] Notificaciones del sistema
- [ ] Historial de comandos avanzado
- [ ] Integración con Spotify/MusicBrainz
- [ ] Panel web interactivo

---

## 🤝 Contribuir

Este es un proyecto personal, pero las sugerencias y PRs son bienvenidas:

1. Fork el repositorio
2. Crea una rama (`git checkout -b feature/mi-feature`)
3. Commit tus cambios (`git commit -m 'Añado mi feature'`)
4. Push a la rama (`git push origin feature/mi-feature`)
5. Abre un Pull Request

---

## 📝 Licencia

MIT License - Libre para usar, modificar y distribuir.

---

## 💬 Soporte

- 📖 Lee la documentación en `docs/`
- 🐛 Reporta bugs en Issues
- 💡 Sugiere features en Discussions

---

**Made with ❤️ by Tutuhck**
