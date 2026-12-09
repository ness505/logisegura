# Avance de perímetro de la Persona 2

Este registro documenta la configuración inicial de `fw-central` y las pruebas posteriores de VPN, HTTPS y SFTP. Se observó `FORWARD DROP` en pruebas posteriores. Queda por confirmar el conjunto completo cargado después del arranque.

| Zona | Interfaz | Dirección |
|---|---|---|
| Internet simulado | `enp0s3` | `10.0.2.10/24` |
| DMZ | `enp0s8` | `10.10.1.1/24` |
| Red interna | `enp0s9` | `10.10.20.1/24` |
| Oficinas | `enp0s10` | `10.10.10.1/24` |

El reenvío IPv4 está habilitado. La ruta por defecto sale por `enp0s3` vía `10.0.2.1`.

## Reglas de la configuración inicial

La lista refleja el orden inicial de `FORWARD`, antes de integrar la VPN y los servicios de la DMZ.

```text
-P FORWARD ACCEPT
-A FORWARD -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
-A FORWARD -i enp0s8 -o enp0s10 -s 10.10.1.0/24 -d 10.10.10.0/24 -m conntrack --ctstate NEW -j DROP
-A FORWARD -i enp0s8 -o enp0s9 -s 10.10.1.0/24 -d 10.10.20.0/24 -m conntrack --ctstate NEW -j DROP
-A FORWARD -i enp0s10 -o enp0s9 -s 10.10.10.10/32 -d 10.10.20.10/32 -p tcp --dport 3306 -m conntrack --ctstate NEW -j ACCEPT
-A FORWARD -o enp0s9 -d 10.10.20.10/32 -p tcp --dport 3306 -m conntrack --ctstate NEW -j DROP
```

La excepción de MariaDB para `pc-oficina` precede al bloqueo general de TCP `3306`. Los demás flujos que no coinciden con las reglas anteriores podían atravesar el firewall por la política inicial `ACCEPT`. [Captura de las reglas y sus contadores](../evidencias/P2-11-reglas-forward.png)

## Pruebas realizadas

- El ping desde `srv-dmz` a `pc-oficina` obtuvo tres respuestas antes de las ACL y cero después. La prueba hacia `srv-interno` también obtuvo cero respuestas. Cada regla de aislamiento registró tres descartes.
- Desde `pc-oficina`, la consulta a MariaDB devolvió `acceso_ok = 1`. Desde `sucursal`, con una ruta temporal vía `fw-central`, el intento agotó el tiempo de espera y el contador de la regla de bloqueo aumentó en cinco paquetes.

## Integración de VPN, HTTPS y SFTP

| Flujo | Regla aplicada | Resultado observado |
|---|---|---|
| VPN de sucursal a la sede | En `INPUT`, IKEv2 (UDP 500 y 4500) y ESP desde `10.0.2.20` a `10.0.2.10`. En `FORWARD`, ICMP desde `10.10.30.1` a `10.10.20.10` con coincidencia de política IPsec de entrada. | El ping a `srv-interno` obtuvo tres respuestas y aumentó el contador de la regla IPsec con `FORWARD DROP`. |
| HTTPS desde Internet simulado | DNAT de `10.0.2.10:443` a `10.10.1.10:443` en `PREROUTING`. Permiso TCP 443 en `FORWARD` de `enp0s3` a `enp0s8` para ese destino original. | Desde `sucursal`, `curl` negoció TLS 1.3, verificó el certificado de `srv-dmz.logisegura.local` y obtuvo `HTTP 200 OK`. |
| SFTP desde Oficinas | Permiso TCP 22 de `10.10.10.0/24` hacia `10.10.1.10`, de `enp0s10` a `enp0s8`. | Desde `pc-oficina`, la sesión por llave llegó a `/archivos` y permitió listar `prueba-sftp.txt`. El permiso TCP 22 registró tráfico nuevo con política `DROP`. |

## Bitácoras y persistencia

- La Persona 5 registró la recepción de syslog en [la bitácora del proyecto](../bitacora.md). Al verificar el conjunto final, comprueba TCP 514 hacia `10.10.20.10` desde `srv-dmz`, `pc-oficina` y `sucursal` por IPsec. La excepción de `srv-dmz` debe preceder al bloqueo de DMZ hacia la red interna.
- Confirma los registros de descartes con `journalctl -k` si se instalaron reglas `LOG`. La política `INPUT` se revisa por separado de `FORWARD`.
- `netfilter-persistent` se observó habilitado. Falta documentar la restauración del conjunto completo y su política tras un reinicio coordinado.
