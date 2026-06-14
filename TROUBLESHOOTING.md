# Troubleshooting - Solución de problemas

## ❌ Errores comunes

### 1. "comando wilson no encontrado"

**Causa**: El enlace simbólico no se creó correctamente.

**Solución**:
```bash
sudo ln -sf ~/.wilson/core/wilson /usr/local/bin/wilson
which wilson
```

---

### 2. "sqlite3: database is locked"

**Causa**: Otro proceso está usando la base de datos.

**Solución**:
```bash
# Cierra todos los procesos de wilson
pkill -f wilson

# Espera un segundo
sleep 1

# Intenta de nuevo
wilson aquarium
```

---

### 3. "python3: module not found: psutil"

**Causa**: No está instalada la librería psutil.

**Solución**:
```bash
pip3 install --user psutil
```

---

### 4. "yt-dlp not found"

**Causa**: YouTube downloader no instalado.

**Solución**:
```bash
pip3 install --user yt-dlp
```

---

### 5. "rofi not found"

**Causa**: Rofi no instalado.

**Solución**:
```bash
# Debian/Ubuntu
sudo apt install rofi

# Fedora
sudo dnf install rofi

# Arch
sudo pacman -S rofi
```

---

### 6. "No puedo reproducir YouTube"

**Causa**: VLC o yt-dlp no funcionan correctamente.

**Solución**:
```bash
# Verifica yt-dlp
yt-dlp "https://www.youtube.com/watch?v=dQw4w9WgXcQ"

# Verifica VLC
vlc --version

# Actualiza yt-dlp
pip3 install --upgrade --user yt-dlp
```

---

### 7. "Ollama no responde"

**Causa**: Ollama no está corriendo o no tiene modelo.

**Solución**:
```bash
# Verifica si está corriendo
wilson assistant status

# Inicia ollama
wilson assistant start

# Descarga un modelo
ollama pull qwen2:0.5b

# Prueba
wilson assistant ask "Hola"
```

---

### 8. "Terminal demasiado pequeña"

**Causa**: La ventana es menor a 40x20 caracteres.

**Solución**:
- Amplía la ventana de la terminal
- Reduce el tamaño de fuente (Ctrl + -)

---

### 9. "Permisos denegados"

**Causa**: Los scripts no tienen permisos de ejecución.

**Solución**:
```bash
chmod +x ~/.wilson/core/*
chmod +x ~/.wilson/modules/*
```

---

### 10. "Base de datos corrupta"

**Causa**: El archivo .db se corrompió.

**Solución**:
```bash
# Backup de la BD actual
cp ~/.wilson/data/wilson.db ~/.wilson/data/wilson.db.backup

# Recrear desde cero
rm ~/.wilson/data/wilson.db
sqlite3 ~/.wilson/data/wilson.db < ~/.wilson/data/schema.sql
```

---

## 📐 Tips generales

### Verificar instalación
```bash
wilson scan
```

### Ver logs
```bash
# Los scripts usan echo, aquí no hay logs tradicionales
# Pero puedes redirigir:
wilson aquarium 2>&1 | tee wilson.log
```

### Reinstalar de cero
```bash
# Backup
cp -r ~/.wilson ~/.wilson.backup

# Limpiar
rm -rf ~/.wilson

# Reinstalar
bash install.sh
```

### Actualizar Wilson
```bash
cd ~/wilson
git pull origin feature/wilson-2.0
bash install.sh
```

---

## 🎆 Preguntas frecuentes

### ¿Puedo usar Wilson en macOS?

Parcialmente. Algunos comandos podrían requerir ajustes. Usa Homebrew para dependencias.

### ¿Cuál es el consumo de recursos?

Muy bajo:
- Acuario: ~15-30 MB RAM
- Dashboard: Actualización cada 3s
- IA: ~500 MB cuando se activa (Ollama)

### ¿Puedo personalizar los colores?

Sí:
- Rofi: Edita `~/.wilson/ui/rofi_config.rasi`
- Scripts: Modifica las variables de color al inicio
- Terminal: Usa tu esquema de colores favorito

### ¿Puedo hacer un backup de mis datos?

Sí:
```bash
wilson backup
```

O manualmente:
```bash
cp -r ~/.wilson/data ~/.wilson/backups/$(date +%Y%m%d)/
```

### ¿Es seguro para datos sensibles?

La base de datos está en texto plano. Para datos sensibles, encríptala:
```bash
encfs ~/.wilson/data ~/.wilson/data_encrypted
```

---

## 🤝 Necesitas ayuda adicional?

1. Verifica el [README.md](README.md)
2. Lee el [CHANGELOG.md](CHANGELOG.md)
3. Abre un [Issue](https://github.com/Tutuhck/wilson/issues)
4. Consulta [Discussions](https://github.com/Tutuhck/wilson/discussions)

---

**Actualización**: 2026-06-14
