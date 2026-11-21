# Direccionamiento de LogiSegura

| Red (VirtualBox) | Rango | Equipos |
|---|---|---|
| internet (Red NAT) | 10.0.2.0/24 | fw-central .10, sucursal .20, kali .50 |
| dmz (interna) | 10.10.1.0/24 | fw-central .1, srv-dmz .10 |
| interna (interna) | 10.10.20.0/24 | fw-central .1, srv-interno .10 |
| oficinas (interna) | 10.10.10.0/24 | fw-central .1, pc-oficina .10 |
| almacen (interna) | 10.10.30.0/24 | sucursal .1 |

| VM | Función | RAM |
|---|---|---|
| fw-central | Firewall/router de la sede, extremo VPN | 512 MB |
| srv-dmz | Servidor web (nginx) y SFTP | 1 GB |
| srv-interno | MariaDB, syslog y Suricata | 2 GB |
| pc-oficina | Estación administrativa (cliente) | 512 MB |
| sucursal | Almacén remoto, extremo VPN | 512 MB |
| kali | Atacante (solo pentest) | 2 GB |
