# Bitácora de trabajo

| Fecha | Persona | Qué se hizo | Evidencia |
|---|---|---|---|
| 2026-11-20 | Persona 1 | Instalación de VirtualBox y Tailscale en la laptop anfitriona; revisión de virtualización y espacio en disco | - |
| 2026-11-20 | Persona 1 | Creación de la Red NAT `internet` (10.0.2.0/24, sin DHCP) con reenvío de puertos SSH 2210 (fw-central) y 2220 (sucursal) | - |
| 2026-11-20 | Persona 1 | Creación del repo privado `logisegura` con la estructura de carpetas, README, `.gitignore` y bitácora | - |
| 2026-11-21 | Persona 1 | Instalación de Ubuntu Server 24.04 en la VM base `ubuntu-base`. | - |
| 2026-11-21 | Persona 1 | OpenSSH no estaba instalado en la base (SSH daba "connection aborted"). Se instaló `openssh-server` y se confirmó el acceso por SSH | - |
| 2026-11-21 | Persona 1 | Preparación de la base: actualización del sistema, zona horaria America/Mexico_City, herramientas (net-tools, curl, tcpdump, nmap, rsyslog), cloud-init sin gestión de red. Snapshot `base-limpia` | - |
| 2026-11-21 | Persona 1 | Clonación de fw-central, srv-dmz, srv-interno y sucursal. **Problema:** `VERR_DISK_FULL` al clonar; los clones quedaron incompletos. **Solución:** eliminarlos y volver a clonar desde el snapshot (clones enlazados / espacio liberado en disco) | - |
| 2026-11-21 | Persona 1 | Identidad propia por VM (hostname, llaves SSH y machine-id) e instalación del software de cada rol: iptables/ufw/strongSwan (fw-central), nginx (srv-dmz), MariaDB y Suricata (srv-interno), strongSwan (sucursal). Snapshot `software-instalado` | - |
| 2026-11-21 | Persona 1 | Configuración de IPs fijas con netplan y cambio a las redes definitivas (`internet`, `dmz`, `interna`, `oficinas`, `almacen`); activación de `ip_forward` en fw-central | - |
| 2026-11-21 | Persona 1 | Pruebas de conectividad: ping entre zonas y a internet desde fw-central, acceso a nginx por HTTP (200 OK), ping a la sucursal. Todas correctas. Snapshot `red-configurada` | - |

