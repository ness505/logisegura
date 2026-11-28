# Avance de perímetro de la Persona 2

Estas son las reglas IPv4 observadas en `fw-central` durante las pruebas. **La política de `FORWARD` sigue en `ACCEPT`. Faltan el DNAT de HTTPS y el cambio de la política a `DROP`.**

| Zona | Interfaz | Dirección |
|---|---|---|
| Internet simulado | `enp0s3` | `10.0.2.10/24` |
| DMZ | `enp0s8` | `10.10.1.1/24` |
| Red interna | `enp0s9` | `10.10.20.1/24` |
| Oficinas | `enp0s10` | `10.10.10.1/24` |

El reenvío IPv4 está habilitado. La ruta por defecto sale por `enp0s3` vía `10.0.2.1`.

## Reglas observadas

La lista refleja el orden de evaluación de `FORWARD` al cierre de las pruebas.

```text
-P FORWARD ACCEPT
-A FORWARD -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
-A FORWARD -i enp0s8 -o enp0s10 -s 10.10.1.0/24 -d 10.10.10.0/24 -m conntrack --ctstate NEW -j DROP
-A FORWARD -i enp0s8 -o enp0s9 -s 10.10.1.0/24 -d 10.10.20.0/24 -m conntrack --ctstate NEW -j DROP
-A FORWARD -i enp0s10 -o enp0s9 -s 10.10.10.10/32 -d 10.10.20.10/32 -p tcp --dport 3306 -m conntrack --ctstate NEW -j ACCEPT
-A FORWARD -o enp0s9 -d 10.10.20.10/32 -p tcp --dport 3306 -m conntrack --ctstate NEW -j DROP
```

La excepción de MariaDB para `pc-oficina` precede al bloqueo general de TCP `3306`. Los demás flujos que no coinciden con las reglas anteriores todavía pueden atravesar el firewall por la política `ACCEPT`. [Captura de las reglas y sus contadores](../evidencias/P2-11-reglas-forward.png)

## Pruebas realizadas

- El ping desde `srv-dmz` a `pc-oficina` obtuvo tres respuestas antes de las ACL y cero después. La prueba hacia `srv-interno` también obtuvo cero respuestas. Cada regla de aislamiento registró tres descartes.
- Desde `pc-oficina`, la consulta a MariaDB devolvió `acceso_ok = 1`. Desde `sucursal`, con una ruta temporal vía `fw-central`, el intento agotó el tiempo de espera y el contador de la regla de bloqueo aumentó en cinco paquetes.

## Pendientes de integración

- Cuando `srv-dmz` escuche en TCP `443`, aplicar y probar el DNAT de `10.0.2.10:443` hacia `10.10.1.10:443` y su permiso correspondiente en `FORWARD`.
- Confirmar con el equipo los flujos de VPN y bitácoras. Si `srv-dmz` debe enviar bitácoras a `srv-interno`, la excepción acordada debe preceder al bloqueo de la DMZ hacia la red interna.
- Cambiar la política de `FORWARD` a `DROP` después de incorporar los permisos acordados. Repetir las pruebas de acceso y bloqueo y guardar la configuración definitiva.
