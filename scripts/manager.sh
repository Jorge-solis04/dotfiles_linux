#!/bin/bash

# --- CONFIGURACIÓN (Pon tus rutas de pwd aquí) ---
RUTA_BACK="/home/jorge/GLOOBRICK/gloobrikBackend"
RUTA_FRONT="/home/jorge/GLOOBRICK/gloobrikFrontend"

# --- COLORES ---
VERDE='\033[0;32m'
AZUL='\033[0;34m'
NC='\033[0m'

clear
echo -e "${VERDE}========================================${NC}"
echo -e "   🧱  PERSONAL DEV MANAGER (midev)  🧱"
echo -e "${VERDE}========================================${NC}"
echo "1) 🐳 Backend (Docker Logs)"
echo "2) 🎨 Frontend (pnpm + Edge)"
echo "3) 🚀 TODO"
echo "4) ❌ Salir"
echo "========================================"
read -p "Opción: " opcion

iniciar_backend() {
    gnome-terminal --window --title="Backend Logs" -- zsh -c "source $HOME/.zshrc; cd '$RUTA_BACK'; source .venv/bin/activate; gloobrik dev prod; exec zsh"

}

iniciar_frontend() {
    code "$RUTA_FRONT" &
    gnome-terminal --window --title="Frontend Server" -- zsh -c "source $HOME/.zshrc; cd '$RUTA_FRONT'; pnpm run dev & sleep 3 && microsoft-edge http://localhost:3000; exec zsh"
} 

case $opcion in
    1) iniciar_backend ;;
    2) iniciar_frontend ;;
    3) iniciar_backend; sleep 1; iniciar_frontend ;;
    4) exit 0 ;;
esac
