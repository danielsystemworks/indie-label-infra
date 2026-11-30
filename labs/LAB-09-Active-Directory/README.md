# LAB-09 — Active Directory, GPO y almacenamiento centralizado

**DSW — Dan System Works | indie-label-infra**

Periodo: 24–29 de noviembre de 2026. Estado: fase funcional completada; revisión de evidencias y publicación pendientes.

Infraestructura empresarial virtualizada para ASIR: Windows Server 2022, dos clientes Windows 11 Pro, identidades centralizadas, DNS, SMB, NTFS y control de aplicaciones mediante AppLocker.

| Equipo | IPv4 | Función |
|---|---|---|
| SRV-AD-01 | 192.168.57.10 | DC, DNS, archivos |
| PC-CLIENTE-01 | 192.168.57.20 | Cliente |
| PC-CLIENTE-02 | 192.168.57.21 | Cliente |

Dominio: `ad.indielabel.test`; NetBIOS: `INDIELABEL`. Red aislada Host-Only #2, 192.168.57.0/24.

## Resultados
- Seis usuarios distribuidos entre IT y FEOE.
- Aislamiento departamental mediante permisos SMB y NTFS.
- AppLocker aplicado progresivamente tras auditoría y simulación.
- Escritorio y Documentos de IT centralizados; lectura y escritura cruzadas entre clientes demostradas con Pedro.
- Configuración regional española centralizada.

## Documentación
- [01-infraestructura](docs/01-infraestructura.md)
- [02-active-directory](docs/02-active-directory.md)
- [03-recursos-compartidos](docs/03-recursos-compartidos.md)
- [04-gpo-redireccion-carpetas](docs/04-gpo-redireccion-carpetas.md)
- [05-gpo-applocker](docs/05-gpo-applocker.md)
- [06-configuracion-regional](docs/06-configuracion-regional.md)
- [07-pruebas-validacion](docs/07-pruebas-validacion.md)
- [08-incidencias](docs/08-incidencias.md)

## Alcance y límites
Un único DC y disco de datos compartido con el sistema; sin redundancia. AppLocker controla ejecución, no garantiza impedir toda instalación. Incidencias ABE por nombre corto y carpetas VirtualBox pendientes. Los scripts incluidos son referencias reconstruidas, no exportaciones originales ni scripts ensayados como conjunto.
