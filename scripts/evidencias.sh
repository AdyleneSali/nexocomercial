#!/bin/bash
SALIDA=~/nexocomercial/evidencias/salida_evidencias.txt
exec > >(tee "$SALIDA") 2>&1

echo "===== P01: HOSTNAME ====="; hostnamectl
echo "===== P01: RED ====="; ip -brief a
echo "===== P07: FIREWALL ====="; sudo ufw status numbered
echo "===== P07: POLITICA ====="; sudo ufw status verbose
echo "===== SERVICIOS ====="; systemctl is-active apache2 smbd cups mariadb
echo "===== P09: DOCKER ====="; docker ps
echo "===== P09: CONTENEDOR ====="; curl -sI http://localhost:8081 | head -3
echo "===== P05: BASE ====="; sudo mariadb -e "SHOW DATABASES;"
echo "===== P05: DATOS ====="; sudo mariadb nexocomercial -e "SELECT * FROM clientes;"
echo "===== P05: DENEGACION ====="; sudo mariadb -u consulta_nexo -p'CONTRASEÑA' -e "DELETE FROM clientes WHERE id=1;"
echo "===== P08: RESPALDOS ====="; sudo ls -lh /srv/respaldos/
echo "===== P08: CONTENIDO ====="; sudo tar -tzf $(sudo ls /srv/respaldos/archivos_*.tar.gz | head -1) | head -10
