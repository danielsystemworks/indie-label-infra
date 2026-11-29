# Changelog — LAB-02

Los cambios se registran en orden cronológico inverso.

## 2026-10-27 — Hardening SSH y validación posterior

- Endurecida la configuración efectiva de SSH: `PermitRootLogin no`, `MaxAuthTries 3`, `PasswordAuthentication no`, `KbdInteractiveAuthentication no` y `X11Forwarding no`.
- Validado el acceso remoto mediante clave pública y el alias de Windows `ssh srv-lnx-01`.
- Confirmado UFW activo, con entrada denegada por defecto y SSH permitido desde `192.168.56.1` por `enp0s8`.
- Revisado el estado de systemd: `running`, sin unidades fallidas.
- Comprobadas las actualizaciones pendientes; tras actualizar `tmux`, no quedaron paquetes actualizables en la última comprobación.
- Actualizado el checklist con las verificaciones realizadas.
- LAB-02 continúa en curso: quedan pendientes la auditoría de usuarios, grupos, privilegios y permisos, la revisión de registros, la automatización Bash y la revisión final de evidencias y publicación.

## 2026-10-26 — Estructura y documentación inicial

- Creada la estructura de evidencias para auditoría, hardening, validación e incidencias.
- Añadidos los siete documentos iniciales de LAB-02.
- Registrados los resultados confirmados de red, DNS, UFW y SSH.
- Separados los resultados verificados de las tareas todavía pendientes.
- El laboratorio continúa en curso; no se declara el cierre técnico.
