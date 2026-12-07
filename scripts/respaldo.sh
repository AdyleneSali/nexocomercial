#!/bin/bash
FECHA=$(date +%Y%m%d_%H%M)
DEST=/srv/respaldos
sudo mariadb-dump --databases nexocomercial > $DEST/nexocomercial_$FECHA.sql
sudo tar -czf $DEST/archivos_$FECHA.tar.gz /srv/samba /var/www
sudo find $DEST -type f -mtime +7 -delete
echo "Respaldo completado: $FECHA"
