#!/bin/bash
# Script de instalación de WILSON 2.0

set -e

echo "🐙 WILSON 2.0 - Script de instalación"
echo ""
echo "Este script configurará WILSON 2.0 en tu sistema."
echo ""

# Colores
CYA='\033[0;36m'
VER='\033[0;32m'
ROJ='\033[0;31m'
NC='\033[0m'

# Detectar SO
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    OS="linux"
elif [[ "$OSTYPE" == "darwin"* ]]; then
    OS="macos"
else
    echo -e "${ROJ}❌ SO no soportado${NC}"
    exit 1
fi

echo -e "${CYA}Sistema detectado: $OS${NC}"
echo ""

# Crear estructura de directorios
echo -e "${CYA}1️⃣  Creando estructura de directorios...${NC}"
mkdir -p ~/.wilson/{core,data/knowledge,modules,ui,backups}
echo -e "${VER}✓ Estructura creada${NC}"
echo ""

# Copiar archivos desde el repositorio actual
echo -e "${CYA}2️⃣  Copiando archivos...${NC}"
cp -v core/* ~/.wilson/core/ 2>/dev/null || true
cp -v modules/* ~/.wilson/modules/ 2>/dev/null || true
cp -v ui/* ~/.wilson/ui/ 2>/dev/null || true
cp -v data/schema.sql ~/.wilson/data/ 2>/dev/null || true
echo -e "${VER}✓ Archivos copiados${NC}"
echo ""

# Dar permisos de ejecución
echo -e "${CYA}3️⃣  Configurando permisos...${NC}"
chmod +x ~/.wilson/core/wilson
chmod +x ~/.wilson/core/*.py
chmod +x ~/.wilson/core/*.sh
chmod +x ~/.wilson/modules/*.sh
chmod +x ~/.wilson/modules/*.py
echo -e "${VER}✓ Permisos configurados${NC}"
echo ""

# Inicializar base de datos
echo -e "${CYA}4️⃣  Inicializando base de datos...${NC}"
if [ -f ~/.wilson/data/schema.sql ]; then
    sqlite3 ~/.wilson/data/wilson.db < ~/.wilson/data/schema.sql
    echo -e "${VER}✓ Base de datos creada${NC}"
else
    echo -e "${ROJ}⚠️  schema.sql no encontrado${NC}"
fi
echo ""

# Crear enlace simbólico
echo -e "${CYA}5️⃣  Instalando comando 'wilson'...${NC}"
sudo ln -sf ~/.wilson/core/wilson /usr/local/bin/wilson
echo -e "${VER}✓ Comando instalado en /usr/local/bin/wilson${NC}"
echo ""

# Verificar instalación
echo -e "${CYA}6️⃣  Verificando instalación...${NC}"
if command -v wilson &> /dev/null; then
    echo -e "${VER}✓ WILSON está listo${NC}"
else
    echo -e "${ROJ}❌ Error: wilson no se puede ejecutar${NC}"
    exit 1
fi
echo ""

# Escanear dependencias
echo -e "${CYA}7️⃣  Escaneando dependencias...${NC}"
wilson scan
echo ""

# Sugerencias finales
echo -e "${CYA}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYA}║${NC} ${VER}✓ INSTALACIÓN COMPLETADA${NC} ${CYA}                          ║${NC}"
echo -e "${CYA}╠════════════════════════════════════════════════════════════╣${NC}"
echo -e "${CYA}║${NC} Próximos pasos:                                         ${CYA}║${NC}"
echo -e "${CYA}║${NC}                                                        ${CYA}║${NC}"
echo -e "${CYA}║${NC}  1. Instalar dependencias:                             ${CYA}║${NC}"
echo -e "${CYA}║${NC}     ${VER}wilson install${NC}                                 ${CYA}║${NC}"
echo -e "${CYA}║${NC}                                                        ${CYA}║${NC}"
echo -e "${CYA}║${NC}  2. Probar acuario:                                    ${CYA}║${NC}"
echo -e "${CYA}║${NC}     ${VER}wilson aquarium${NC}                                ${CYA}║${NC}"
echo -e "${CYA}║${NC}                                                        ${CYA}║${NC}"
echo -e "${CYA}║${NC}  3. Ver ayuda:                                         ${CYA}║${NC}"
echo -e "${CYA}║${NC}     ${VER}wilson help${NC}                                    ${CYA}║${NC}"
echo -e "${CYA}║${NC}                                                        ${CYA}║${NC}"
echo -e "${CYA}║${NC}  4. Abrir menú gráfico:                                ${CYA}║${NC}"
echo -e "${CYA}║${NC}     ${VER}wilson menu${NC}                                    ${CYA}║${NC}"
echo -e "${CYA}║${NC}                                                        ${CYA}║${NC}"
echo -e "${CYA}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${VER}📖 Documentación: README.md${NC}"
echo -e "${VER}🌐 Repo: https://github.com/Tutuhck/wilson${NC}"
echo ""
