#!/usr/bin/env bash

set -e

TEMPLATE_DIR="$HOME/Entorno_Optimo/01_Desarrollo/Plantillas/python_base"
TARGET_BASE_DIR="$HOME/Entorno_Optimo/02_Automatizacion"

PROJECT_NAME="$1"
PROJECT_DIR="$TARGET_BASE_DIR/$PROJECT_NAME"

if [ -z "$PROJECT_NAME" ]; then
    echo "Uso: crear_proyecto_full.sh NombreDelProyecto"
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

echo "========================================"
echo "Creando proyecto: $PROJECT_NAME"
echo "========================================"

cp -r "$TEMPLATE_DIR" "$PROJECT_DIR"

ENV_FILE="$PROJECT_DIR/.env"
ENV_EXAMPLE_FILE="$PROJECT_DIR/.env.example"
README_FILE="$PROJECT_DIR/README.md"

if [ -f "$ENV_EXAMPLE_FILE" ]; then
    cp "$ENV_EXAMPLE_FILE" "$ENV_FILE"
    sed -i "s/^APP_NAME=.*/APP_NAME=$PROJECT_NAME/" "$ENV_FILE"
fi

if [ -f "$README_FILE" ]; then
    cat > "$README_FILE" <<EOF
# $PROJECT_NAME

Proyecto generado automáticamente desde la plantilla python_base del ecosistema Entorno Fedora Óptimo.

## Objetivo
Desarrollar el proyecto $PROJECT_NAME con arquitectura modular, reproducible y escalable.

## Estructura base
- src/core
- src/services
- src/utils
- config
- data
- docs
- logs

## Puesta en marcha rápida
1. Activar entorno virtual:
source .venv/bin/activate

2. Ejecutar prueba:
python -m src.main
EOF
fi

echo ""
echo "Creando entorno virtual..."
python3 -m venv "$PROJECT_DIR/.venv"

echo ""
echo "Instalando dependencias base..."
source "$PROJECT_DIR/.venv/bin/activate"
pip install --upgrade pip setuptools wheel
pip install -r "$PROJECT_DIR/requirements.txt"
deactivate

echo ""
echo "Inicializando repositorio Git local..."
cd "$PROJECT_DIR"
git init
git add .
git commit -m "Inicialización automática del proyecto $PROJECT_NAME"

echo ""
echo "========================================"
echo "Proyecto creado correctamente"
echo "========================================"
echo "Ruta: $PROJECT_DIR"
echo ""
echo "Pasos siguientes:"
echo "cd \"$PROJECT_DIR\""
echo "source .venv/bin/activate"
echo "python -m src.main"
