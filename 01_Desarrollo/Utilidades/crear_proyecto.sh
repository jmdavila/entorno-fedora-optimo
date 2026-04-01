#!/usr/bin/env bash

set -e

TEMPLATE_DIR="$HOME/Entorno_Optimo/01_Desarrollo/Plantillas/python_base"
TARGET_BASE_DIR="$HOME/Entorno_Optimo/02_Automatizacion"

PROJECT_NAME="$1"
PROJECT_DIR="$TARGET_BASE_DIR/$PROJECT_NAME"

if [ -z "$PROJECT_NAME" ]; then
    echo "Uso: crear_proyecto.sh NombreDelProyecto"
    exit 1
fi

if [ ! -d "$TEMPLATE_DIR" ]; then
    echo "Error: no existe la plantilla base en:"
    echo "$TEMPLATE_DIR"
    exit 1
fi

if [ -d "$PROJECT_DIR" ]; then
    echo "Error: el proyecto '$PROJECT_NAME' ya existe en:"
    echo "$PROJECT_DIR"
    exit 1
fi

echo "Creando proyecto '$PROJECT_NAME'..."
cp -r "$TEMPLATE_DIR" "$PROJECT_DIR"

ENV_FILE="$PROJECT_DIR/.env"
ENV_EXAMPLE_FILE="$PROJECT_DIR/.env.example"

if [ -f "$ENV_EXAMPLE_FILE" ]; then
    cp "$ENV_EXAMPLE_FILE" "$ENV_FILE"
    sed -i "s/^APP_NAME=.*/APP_NAME=$PROJECT_NAME/" "$ENV_FILE"
fi

README_FILE="$PROJECT_DIR/README.md"
if [ -f "$README_FILE" ]; then
    cat > "$README_FILE" <<EOF
# $PROJECT_NAME

Proyecto generado automáticamente desde la plantilla \`python_base\` del ecosistema Entorno Fedora Óptimo.

## Objetivo
Definir y desarrollar el proyecto $PROJECT_NAME dentro de una arquitectura modular, reproducible y escalable.

## Pasos siguientes
1. Entrar al proyecto:
   \`\`\`bash
   cd ~/Entorno_Optimo/02_Automatizacion/$PROJECT_NAME
   \`\`\`

2. Crear entorno virtual:
   \`\`\`bash
   python3 -m venv .venv
   \`\`\`

3. Activar entorno virtual:
   \`\`\`bash
   source .venv/bin/activate
   \`\`\`

4. Instalar dependencias:
   \`\`\`bash
   pip install --upgrade pip setuptools wheel
   pip install -r requirements.txt
   \`\`\`

5. Ejecutar prueba:
   \`\`\`bash
   python -m src.main
   \`\`\`
EOF
fi

echo "Proyecto creado correctamente en:"
echo "$PROJECT_DIR"

echo ""
echo "Pasos siguientes:"
echo "cd \"$PROJECT_DIR\""
echo "python3 -m venv .venv"
echo "source .venv/bin/activate"
echo "pip install --upgrade pip setuptools wheel"
echo "pip install -r requirements.txt"
echo "python -m src.main"
