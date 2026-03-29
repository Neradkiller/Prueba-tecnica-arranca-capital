#!/bin/bash

# Script de instalación para Notas Arranca Capital
# Clona los repositorios del Backend y Frontend en las carpetas correctas.

echo "====================================================="
echo "📥 Iniciando instalación de Notas Arranca Capital..."
echo "====================================================="

# Función para clonar o hacer pull
clone_or_pull() {
    REPO_URL=$1
    DIR_NAME=$2
    
    if [ -d "$DIR_NAME" ]; then
        echo "✅ El directorio '$DIR_NAME' ya existe. Actualizando (git pull)..."
        cd "$DIR_NAME" || exit
        git pull origin main
        cd ..
    else
        echo "🚀 Clonando '$DIR_NAME' desde $REPO_URL..."
        git clone "$REPO_URL" "$DIR_NAME"
    fi
}

echo ""
echo "backend..."
clone_or_pull "https://github.com/Neradkiller/prueba-tecnica-arranca-back" "notas-arranca-capital-back"

echo ""
echo "frontend..."
clone_or_pull "https://github.com/Neradkiller/prueba-tecnca-arranca-front" "notas-arranca-capital-front"

echo ""
echo "====================================================="
echo "✅ Repositorios descargados/actualizados correctamente."
echo "====================================================="

if [ ! -f ".env" ]; then
    echo "⚙️ Configurando archivo .env usando la plantilla .env.example..."
    cp .env.example .env
    echo "✅ Archivo .env creado. Puedes editarlo si lo necesitas."
fi

echo ""
echo "🐳 Para levantar el ecosistema, ejecuta:"
echo "   docker-compose up --build -d"
echo "====================================================="
