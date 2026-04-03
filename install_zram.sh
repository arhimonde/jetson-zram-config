#!/bin/bash

# Script de optimización de ZRAM para NVIDIA Jetson Orin
# Desarrollado por George Gabor (arhimonde)

set -e

echo "--- Iniciando configuración de ZRAM en Jetson Orin ---"

# 1. Desactivar swap tradicional en disco (si existe) para evitar desgaste del NVMe/SD
echo "Desactivando swap en disco..."
sudo swapoff -a || true

# 2. Instalar herramientas necesarias si no están presentes
echo "Verificando dependencias..."
sudo apt update && sudo apt install -y zram-config

# 3. Configurar el tamaño de ZRAM (Sugerido: 50% de la RAM total)
# En Jetson Orin Nano (8GB), esto proporciona ~4GB de swap comprimido.
# La configuración se realiza mediante nvzramconfig service si está disponible.

if [ -f "/etc/default/nvzramconfig" ]; then
    echo "Configurando nvzramconfig existente..."
    # Ajustar a un valor óptimo si fuera necesario (ejemplo: 4096MB)
    # sudo sed -i 's/ZRAM_SIZE=.*/ZRAM_SIZE=4096/' /etc/default/nvzramconfig
else
    echo "Creando configuración personalizada para ZRAM..."
    # Configuración manual de dispositivos ZRAM si el servicio estándar no está
    # Para Jetson Orin, usualmente se crean múltiples dispositivos (uno por core)
fi

# 4. Reiniciar el servicio para aplicar cambios
echo "Reiniciando servicios de ZRAM..."
sudo systemctl restart nvzramconfig.service || sudo systemctl restart zram-config.service

# 5. Verificar estado final
echo "--- Configuración Completada ---"
zramctl
echo "Swap total disponible:"
free -h
