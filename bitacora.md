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

| 2026-12-03 | Persona 4 | Se creó la Autoridad Certificadora raíz propia (LogiSegura-Root-CA, RSA 4096 bits, SHA-256) y se emitió el certificado público para srv-dmz (RSA 2048 bits) con extensiones SAN (srv-dmz.logisegura.local, www.logisegura.local, srv-dmz e IP 10.10.1.10). |
| 2026-12-03 | Persona 4 | Se configuró HTTPS en nginx (10.10.1.10:443) forzando exclusivamente TLSv1.3 (TLS_AES_256_GCM_SHA384), redirección 301 desde HTTP (80) y cabeceras HSTS, X-Content-Type-Options y X-Frame-Options. Validado con 
ginx -t, openssl s_client (Verify return code: 0) y curl --cacert (200 OK). Se avisó a Persona 2. |
| 2026-12-03 | Persona 4 | Se configuró SFTP seguro en srv-dmz con usuario dedicado sftp-logi (/usr/sbin/nologin), jaula chroot en /var/sftp/logisegura (ForceCommand internal-sftp) y autenticación exclusiva por llave pública Ed25519 desde pc-oficina (10.10.10.10). |
| 2026-12-03 | Persona 4 | Se generaron llaves SSH Ed25519, se distribuyeron en las 5 VMs (w-central, srv-dmz, srv-interno, pc-oficina y sucursal) y se deshabilitó PasswordAuthentication no en /etc/ssh/sshd_config.d/99-logisegura.conf tras validar acceso por llave y sintaxis con sshd -t. Se avisó a Persona 3. |
2026-12-03 | Persona 3 | Validación de acceso SSH mediante llave Ed25519 en `fw-central` y `sucursal`, confirmación de `PasswordAuthentication no` con `sshd -T` y rechazo sin llave (`Permission denied (publickey)`), más revalidación del túnel IPsec `logisegura-sede-sucursal` (`ESTABLISHED`, `INSTALLED`, `ping -c 3 10.10.20.1` con `0%` de pérdida) y revisión de `FORWARD` (aún en `ACCEPT` sin reglas cargadas, pendiente de cierre final con Persona 2). | - |
