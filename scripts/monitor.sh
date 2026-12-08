#!/bin/bash

FECHA=$(date "+%Y-%m-%d %H:%M:%S")
USUARIO=$(whoami)
ARCHIVO_LOG="/home/borz/estudios_cloud/primer-repo/scripts/estado_sistema.log"

echo "=== Reporte del sistema: $FECHA ===" >> $ARCHIVO_LOG
echo "Ejecutado por: $USUARIO" >> $ARCHIVO_LOG

MEMORIA_DISPONIBLE=$(free -h | grep Mem | awk '{print $7}')
DISCO_USO=$(df -h / | tail -1 | awk '{print $5}')

echo "Memoria RAM disponible: $MEMORIA_DISPONIBLE" >> $ARCHIVO_LOG
echo "Disco principal ocupado: $DISCO_USO" >> $ARCHIVO_LOG
if ping -c 1 -W 2 8.8.8.8 > /dev/null 2>&1; then
    echo "Estado de Red: CONECTADO (OK)" >> $ARCHIVO_LOG
else
    echo "Estado de Red: ALERTA - Sin conexion" >> $ARCHIVO_LOG
fi

echo "----------------------------------------" >> $ARCHIVO_LOG
echo "Reporte guardado con exito en $ARCHIVO_LOG"