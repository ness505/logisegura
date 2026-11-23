# Guía del laboratorio LogiSegura

## Topología
Ver `topologia/diagrama.png` y `topologia/direccionamiento.md`.

## Máquinas virtuales
Todas son Ubuntu Server 24.04 (Kali solo para el pentest). Hipervisor: Oracle VirtualBox, en la laptop anfitriona.
Usuario: `admin`. Contraseña: (la acordada por el equipo; se cambiará a llaves SSH).

| VM | IP | Rol | RAM |
|---|---|---|---|
| fw-central | 10.0.2.10 (WAN), 10.10.1.1, 10.10.20.1, 10.10.10.1 | Firewall, router, extremo VPN | 512 MB |
| srv-dmz | 10.10.1.10 | nginx, SFTP | 1 GB |
| srv-interno | 10.10.20.10 | MariaDB, syslog, Suricata | 2 GB |
| pc-oficina | 10.10.10.10 | Estación administrativa (cliente) | 512 MB |
| sucursal | 10.0.2.20 (WAN), 10.10.30.1 | Almacén remoto, extremo VPN | 512 MB |
| kali | 10.0.2.50 | Atacante (solo pentest) | 2 GB |

## Redes de VirtualBox
- `internet`: Red NAT 10.0.2.0/24 (sin DHCP).
- `dmz`, `interna`, `oficinas`, `almacen`: Redes internas.

## Orden de encendido
1. fw-central
2. srv-dmz, srv-interno, pc-oficina, sucursal
3. kali solo cuando se haga el pentest

## Acceso por SSH
Las VMs no se manejan desde VirtualBox: se entra por SSH a través de la laptop anfitriona (Tailscale).
El reenvío de puertos de la Red NAT expone fw-central en el puerto 2210 y sucursal en el 2220. Las VMs internas se alcanzan saltando por fw-central.

Archivo `~/.ssh/config` de cada integrante (en Windows: `C:\Users\TU_USUARIO\.ssh\config`):

```
Host fw
  HostName IP-TAILSCALE-DE-LA-ANFITRIONA
  Port 2210
  User admin
Host sucursal
  HostName IP-TAILSCALE-DE-LA-ANFITRIONA
  Port 2220
  User admin
Host srv-dmz
  HostName 10.10.1.10
  User admin
  ProxyJump fw
Host srv-interno
  HostName 10.10.20.10
  User admin
  ProxyJump fw
Host pc-oficina
  HostName 10.10.10.10
  User admin
  ProxyJump fw
```

Ejemplo: `ssh fw`, `ssh srv-dmz`.

## Snapshots
Cada VM tiene: `base-limpia`, `software-instalado` y `red-configurada`. Para volver atrás se restaura desde VirtualBox (lo hace la anfitriona; pídeselo antes de probar algo arriesgado).

## Estado actual
- Las VMs aún **no tienen reglas de firewall**: el tráfico entre zonas pasa libremente (Persona 2 las configura).
- fw-central ya hace de router (`ip_forward=1`).
- Las VMs internas **no tienen internet**. Si hace falta instalar un paquete, se cambia temporalmente su adaptador 1 a NAT (avisar a la anfitriona).
- **Persona 2:** las ACLs deben dejar entrar SSH desde fw-central a las VMs internas, porque así se conectan los demás. `pc-oficina` sirve para probar las ACLs (por ejemplo, que llegue a la web pero no a la base de datos).
- Instalado, sin configurar: nginx (srv-dmz), MariaDB y Suricata (srv-interno), strongSwan (fw-central y sucursal), cliente MariaDB (pc-oficina).

## Respaldo
OVA de las VMs: https://drive.google.com/drive/folders/1kSCiVWfdiUEbTtJi3XXJrYLcG2bqKjm3?usp=drive_link
