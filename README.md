# NexoComercial - Infraestructura de Servidores

Proyecto integrador final - Administracion de Servidores.

## Servidor
- Hostname: nexocomercial-srv
- SO: Kali Linux (kernel 6.16)
- Red: 192.168.56.102 (host-only) / 10.0.3.15 (NAT)

## Servicios implementados
| Servicio | Puerto | Estado |
|---|---|---|
| SSH | 22 | Activo (solo subred 192.168.56.0/24) |
| Apache | 80 | Activo - Intranet NexoComercial |
| Samba | 445 | Activo - publico, ventas, almacen, direccion |
| CUPS | 631 | Activo - cola impresora_prueba |
| MariaDB | 3306 | Activo (denegado externo por UFW) |
| Docker nginx | 8080, 8081 | Activo - web_nexo, web_persistente |

## Despliegue rapido
    sudo systemctl start apache2 smbd cups mariadb
    docker start web_nexo web_persistente

## Recuperacion
    sudo mariadb < /srv/respaldos/nexocomercial_FECHA.sql
    sudo tar -xzf /srv/respaldos/archivos_FECHA.tar.gz -C /

## Respaldos
- Ubicacion: /srv/respaldos
- Frecuencia: diaria
- RPO: 24 h / RTO: 2 h
