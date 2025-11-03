#!/usr/bin/env bash
# instlador de dotfile fish

# crea variable de el directorio de el dotfile
cd ..
cd fish
FISH_DIR=$(pwd)

# eliminar directorio si es que exite
FISH_DIR_CONFIG="$HOME/.config/fish/"
if [ -e "$FISH_DIR_CONFIG" ]; then 
    rm -fr "$FISH_DIR_CONFIG" 
fi

# crear enlace de el dotfile a la configuracion
ln -sf "$FISH_DIR" "$HOME/.config/"

echo "instalacion completada"

source "$FISH_DIR_CONFIG"

