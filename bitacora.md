# Bitácora de trabajo

| Fecha | Persona | Qué se hizo | Evidencia |
|---|---|---|---|
| 2026-11-20 | Persona 1 | Instalación de VirtualBox y Tailscale en la laptop anfitriona; revisión de virtualización y espacio en disco | [P1-01](evidencias/P1-01-virtualbox-tailscale.png) |
| 2026-11-20 | Persona 1 | Creación de la Red NAT `internet` (10.0.2.0/24, sin DHCP) con reenvío de puertos SSH 2210 (fw-central) y 2220 (sucursal) | [P1-02](evidencias/P1-02-red-nat.png) |
| 2026-11-20 | Persona 1 | Creación del repo privado `logisegura` con la estructura de carpetas, README, `.gitignore` y bitácora | [P1-03](evidencias/P1-03-repo-github.png) |
| 2026-11-21 | Persona 1 | Instalación de Ubuntu Server 24.04 en la VM base `ubuntu-base`. | - | 
| 2026-11-21 | Persona 1 | Preparación de la base: actualización del sistema, zona horaria America/Mexico_City, herramientas (net-tools, curl, tcpdump, nmap, rsyslog), cloud-init sin gestión de red. Snapshot `base-limpia` | [P1-07](evidencias/P1-07-snapshot-base.png) |
| 2026-11-21 | Persona 1 | Clonación de fw-central, srv-dmz, srv-interno y sucursal. | - |
| 2026-11-21 | Persona 1 | Identidad propia por VM (hostname, llaves SSH y machine-id) e instalación del software de cada rol: iptables/ufw/strongSwan (fw-central), nginx (srv-dmz), MariaDB y Suricata (srv-interno), strongSwan (sucursal). Snapshot `software-instalado` | [MariaDB](evidencias/P1-09-software-instalado-mariadb.png), [nginx](evidencias/P1-09-software-instalado-nginx.png) |
| 2026-11-21 | Persona 1 | Configuración de IPs fijas con netplan y cambio a las redes definitivas (`internet`, `dmz`, `interna`, `oficinas`, `almacen`); activación de `ip_forward` en fw-central | [P1-10](evidencias/P1-10-ip-br-a-fw-central.png), [acceso SSH](evidencias/P1-06-ssh-base.png) |
| 2026-11-21 | Persona 1 | Pruebas de conectividad: ping entre zonas y a internet desde fw-central, acceso a nginx por HTTP (200 OK), ping a la sucursal. Todas correctas. Snapshot `red-configurada` | [P1-11](evidencias/P1-11-pruebas-ping.jpeg), [P1-16](evidencias/P1-16-sucursal-ping.jpeg), [P1-17](evidencias/P1-17-srv-interno-ping.jpeg), [P1-18](evidencias/P1-18-srv-dmz-ping.jpeg) |
| 2026-11-21 | Persona 1 | Se agregó `pc-oficina` (10.10.10.10) en la red `oficinas` con cliente MariaDB, para probar las ACLs. Ping a fw-central, srv-dmz y srv-interno correctos | [P1-12](evidencias/P1-12-pc-oficina-pings.jpeg) |
| 2026-11-23 | Persona 1 | Se exportaron las 5 VMs en formato OVA y se subieron a la nube como respaldo del laboratorio | - |
| 2026-11-23 | Persona 1 | Kali Linux. **Problema:** la imagen prefabricada no arrancó (`grub rescue`). **Solución:** instalación desde el ISO (Xfce y herramientas top10), IP 10.0.2.50 en la Red NAT `internet`. Pruebas de ping correctas | [P1-15](evidencias/P1-15-kali-ping.jpeg) |
| — | Persona 2 | Se configuró el acceso SSH mediante Tailscale y se verificó el acceso a las cinco VMs del laboratorio. | — |
| — | Persona 2 | Se verificaron las interfaces, la ruta por defecto y el reenvío IPv4 de fw-central. UFW estaba inactivo, FORWARD tenía política ACCEPT y la tabla NAT no tenía reglas. El ping inicial entre DMZ y Oficinas obtuvo tres respuestas. | [P2-01](evidencias/P2-01-interfaces-fw-central.png), [P2-02](evidencias/P2-02-estado-inicial-iptables.png), [P2-03](evidencias/P2-03-dmz-oficinas-antes.png) |
| — | Persona 2 | Se bloquearon las conexiones nuevas de la DMZ hacia Oficinas y la red interna. Los pings de verificación no recibieron respuesta y cada regla registró tres descartes. | [P2-04](evidencias/P2-04-dmz-oficinas-bloqueo.png), [P2-05](evidencias/P2-05-dmz-red-interna-bloqueo.png), [P2-06](evidencias/P2-06-contadores-aislamiento-dmz.png) |
| — | Persona 2 | Se permitió MariaDB desde pc-oficina. La consulta de prueba devolvió acceso_ok = 1. Desde sucursal el intento agotó el tiempo de espera y el contador del bloqueo aumentó en cinco paquetes. | [P2-07](evidencias/P2-07-mariadb-consulta-permitida.png), [P2-08](evidencias/P2-08-mariadb-contador-accept.png), [P2-09](evidencias/P2-09-mariadb-sucursal-sin-acceso.png), [P2-10](evidencias/P2-10-mariadb-contador-drop.png) |
| — | Persona 2 | Se agregó la regla ESTABLISHED, RELATED al inicio de FORWARD. Quedan pendientes el DNAT de HTTPS, las excepciones acordadas para VPN y bitácoras, el cambio de FORWARD a DROP y la validación conjunta. | [P2-11](evidencias/P2-11-reglas-forward.png), [Reglas del avance](firewall/reglas-avance.md) |

En las entradas de la Persona 2, el guion indica que no se registró la fecha de ejecución.
