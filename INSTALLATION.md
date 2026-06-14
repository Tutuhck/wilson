# Más información

## Requisitos del sistema

- **Linux** (probado en Ubuntu 20.04+, Fedora 33+, Arch)
- **Python 3.8+**
- **Bash 5.0+**
- **SQLite 3.33+**
- **Terminal con soporte Unicode**

### Recomendado

- **RAM**: 2GB+ (para IA local)
- **Disco**: 5GB+ (para modelos Ollama)
- **CPU**: Dual-core o superior
- **Conexión**: Recomendada para descargas YouTube

---

## Dependencias opcionales

| Herramienta | Versión | Propósito | Instalación |
|---|---|---|---|
| `python3-psutil` | 5.8+ | Monitor del sistema | `pip3 install psutil` |
| `yt-dlp` | 2023+ | Descargar YouTube | `pip3 install yt-dlp` |
| `vlc` | 3.0+ | Reproducción multimedia | `apt install vlc` |
| `fzf` | 0.27+ | Búsqueda interactiva | `apt install fzf` |
| `rofi` | 1.6+ | Lanzador gráfico | `apt install rofi` |
| `jq` | 1.6+ | Procesador JSON | `apt install jq` |
| `ollama` | latest | IA local | Ver ollama.ai |
| `gh` | 2.0+ | GitHub CLI | Ver cli.github.com |
| `conky` | 1.11+ | Panel de sistema | `apt install conky` |

---

## Archivos generados por Wilson

Al ejecutarse, Wilson crea:

```
~/.wilson/data/
├── wilson.db              (Base de datos principal)
├── snippets.db            (Base de snippets)
├── github_repos.db        (Repos guardados)
├── notas/                 (Notas en Markdown)
├── knowledge/             (Base de conocimiento)
└── ollama.pid             (PID de proceso Ollama)

~/.wilson/backups/
└── YYYYMMDD_HHMMSS/       (Backups automáticos)
    ├── wilson.db
    └── knowledge/
```

---

## Especificaciones técnicas

### Base de datos

- **Motor**: SQLite 3
- **Ubicación**: `~/.wilson/data/wilson.db`
- **Tablas**: 7 (estado, criaturas, logros, misiones, libros, github_repos)
- **Tamaño típico**: <5 MB

### Acuario

- **Motor gráfico**: Python curses
- **FPS**: ~20 fps
- **Colores soportados**: 8 pares de color estándar
- **Máx criaturas**: Sin límite (optimizado hasta ~100)

### IA

- **Motor**: Ollama
- **Modelo recomendado**: qwen2:0.5b (~400 MB)
- **Modelos alternativos**: mistral:7b, neural-chat:7b
- **Latencia**: 1-5 segundos por respuesta

---

## Rendimiento

### Consumo de memoria

| Componente | RAM típica | Máximo |
|---|---|---|
| Wilson CLI | 5 MB | 10 MB |
| Acuario | 15 MB | 30 MB |
| Dashboard | 10 MB | 15 MB |
| IA (Ollama) | 500 MB | 1 GB |
| Sistema completo | ~550 MB | ~1.1 GB |

### Consumo de CPU

- **Idle**: <1%
- **Acuario**: 5-15% (1 core)
- **IA (respuesta)**: 50-100% (todos los cores)
- **Dashboard**: <5%

---

## Seguridad

### Notas de seguridad

1. **Base de datos en texto plano**: No guardes secretos sensibles
2. **Scripts ejecutables**: Revisa cualquier código antes de ejecutar
3. **Ollama local**: No se envían datos a internet
4. **GitHub token**: Autenticación segura a través de `gh auth`

### Encriptación

Para encriptar `~/.wilson`:

```bash
# Con LUKS
sudo cryptsetup luksFormat /dev/loopback

# O con EncFS
encfs ~/.wilson ~/.wilson.encrypted
```

---

## Integración con otros sistemas

### Shell personalizado

Añade a `~/.bashrc` o `~/.zshrc`:

```bash
# Alias rápidos
alias w='wilson'
alias wa='wilson aquarium'
alias wyt='wilson youtube'
alias wai='wilson assistant'
alias wn='wilson notes'

# Autocompletado
completions=(aquarium dashboard youtube assistant library notes timer snippets github)
for cmd in "${completions[@]}"; do
    alias "w$cmd"="wilson $cmd"
done
```

### Cron jobs

```bash
# Backup diario a las 3 AM
0 3 * * * /home/usuario/.wilson/core/wilson backup

# Escanear dependencias cada semana
0 0 * * 0 /home/usuario/.wilson/core/wilson scan
```

### Systemd service

Crea `/etc/systemd/user/wilson-assistant.service`:

```ini
[Unit]
Description=Wilson AI Assistant
After=network.target

[Service]
Type=simple
ExecStart=%h/.wilson/core/wilson assistant start
Restart=on-failure

[Install]
WantedBy=default.target
```

Usa con:
```bash
systemctl --user enable wilson-assistant
systemctl --user start wilson-assistant
```

---

## Desarrollo futuro

En el roadmap:

- [ ] Interfaz web (Flask)
- [ ] Sincronización en la nube
- [ ] Integración con Todoist
- [ ] Soporte para múltiples usuarios
- [ ] Plugins personalizados
- [ ] API REST
- [ ] Notificaciones del escritorio
- [ ] Soporte para Windows (WSL2)

---

## Referencias y recursos

### Documentación oficial
- [Python.org](https://python.org)
- [Bash Manual](https://www.gnu.org/software/bash/manual/)
- [SQLite Docs](https://www.sqlite.org/docs.html)
- [Ollama](https://ollama.ai)

### Herramientas relacionadas
- [Rofi](https://davatorium.github.io/rofi/)
- [fzf](https://github.com/junegunn/fzf)
- [yt-dlp](https://github.com/yt-dlp/yt-dlp)
- [GitHub CLI](https://cli.github.com)

---

**Última actualización**: 2026-06-14
