# Bitácora de trabajo

| Fecha | Persona | Qué se hizo | Evidencia |
|---|---|---|---|
| 2026-11-20 | Persona 1 | Instalación de VirtualBox y Tailscale en la laptop anfitriona; revisión de virtualización y espacio en disco | - |
| 2026-11-20 | Persona 1 | Creación de la Red NAT `internet` (10.0.2.0/24, sin DHCP) con reenvío de puertos SSH 2210 (fw-central) y 2220 (sucursal) | - |
| 2026-11-20 | Persona 1 | Creación del repo privado `logisegura` con la estructura de carpetas, README, `.gitignore` y bitácora | - |
| 2026-11-21 | Persona 1 | Instalación de Ubuntu Server 24.04 en la VM base `ubuntu-base`. | - | 
| 2026-11-21 | Persona 1 | Preparación de la base: actualización del sistema, zona horaria America/Mexico_City, herramientas (net-tools, curl, tcpdump, nmap, rsyslog), cloud-init sin gestión de red. Snapshot `base-limpia` | - |
| 2026-11-21 | Persona 1 | Clonación de fw-central, srv-dmz, srv-interno y sucursal. | - |
| 2026-11-21 | Persona 1 | Identidad propia por VM (hostname, llaves SSH y machine-id) e instalación del software de cada rol: iptables/ufw/strongSwan (fw-central), nginx (srv-dmz), MariaDB y Suricata (srv-interno), strongSwan (sucursal). Snapshot `software-instalado` | - |
| 2026-11-21 | Persona 1 | Configuración de IPs fijas con netplan y cambio a las redes definitivas (`internet`, `dmz`, `interna`, `oficinas`, `almacen`); activación de `ip_forward` en fw-central | - |
| 2026-11-21 | Persona 1 | Pruebas de conectividad: ping entre zonas y a internet desde fw-central, acceso a nginx por HTTP (200 OK), ping a la sucursal. Todas correctas. Snapshot `red-configurada` | - |
| 2026-11-21 | Persona 1 | Se agregó `pc-oficina` (10.10.10.10) en la red `oficinas` con cliente MariaDB, para probar las ACLs. Ping a fw-central, srv-dmz y srv-interno correctos | - |
| 2026-11-23 | Persona 1 | Se exportaron las 5 VMs en formato OVA y se subieron a la nube como respaldo del laboratorio | - |

