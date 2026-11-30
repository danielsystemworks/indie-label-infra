# Infraestructura
Windows Server 2022 Standard Evaluation (experiencia de escritorio) y dos Windows 11 Pro. VirtualBox con NAT y Host-Only #2; LAN aislada durante las pruebas.

| Equipo | IP /24 | DNS | Puerta de enlace LAN |
|---|---|---|---|
| Anfitrión Host-Only #2 | 192.168.57.1 | — | — |
| SRV-AD-01 | 192.168.57.10 | 192.168.57.10 | Ninguna |
| PC-CLIENTE-01 | 192.168.57.20 | 192.168.57.10 | Ninguna |
| PC-CLIENTE-02 | 192.168.57.21 | 192.168.57.10 | Ninguna |

Se conserva la red Linux 192.168.77.0/24. DHCP de VirtualBox deshabilitado en la red AD. Adaptador 2 conectado a `VirtualBox Host-Only Ethernet Adapter #2`, cable conectado. ICMP permitido mediante reglas acotadas a los equipos de prueba.

```mermaid
graph TD
 S[SRV-AD-01 .10] --- N[Host-Only 2: 192.168.57.0/24]
 N --- C1[PC-CLIENTE-01 .20]
 N --- C2[PC-CLIENTE-02 .21]
```

Diagnóstico: comprobar adaptador virtual, IP, ARP, ICMP y DNS. `Get-NetNeighbor` permite detectar fallos de resolución de vecinos. Un ping con destino inaccesible no acredita conectividad aunque indique cero pérdidas.
