# Incidencias
- Host-Only incorrecta en ambos clientes: conectados a red Linux pese a IP de AD. Corregido seleccionando adaptador #2; ICMP bidireccional confirmado.
- Windows Home en cliente 01: unión no compatible; cambio a Professional y unión confirmada.
- Arranque ISO UEFI: pulsar una tecla al aviso de arranque CD/DVD.
- Marta deshabilitada: restablecimiento de contraseña conforme a complejidad, habilitación y acceso posterior.
- DNS inverso: zona y PTR añadidos.
- ABE: nombre corto mostraba carpetas ajenas, pero acceso denegado; FQDN e IP mostraban solo carpeta propia. Causa no determinada; no atribuir a Kerberos sin pruebas. GPO conserva nombre corto.
- VirtualBox shared folders: unidad con X roja tras cambio de usuario, incluso en auditoría AppLocker. Causa no determinada; investigación aplazada.
- Portapapeles multilínea PowerShell: orden de pegado problemático; usar comandos individuales o archivos .ps1.
