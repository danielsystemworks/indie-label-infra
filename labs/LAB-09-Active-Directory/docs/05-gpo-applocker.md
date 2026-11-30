# GPO-FEOE-RestriccionSoftware
Vinculada a OU Equipos y FEOE; la primera es imprescindible para la configuración de equipo. AppIDSvc automático. Reglas de usuario determinan las excepciones. No filtrar exclusivamente por GG-FEOE porque la política de equipo debe llegar a los clientes.

| Colección v11 | Modo | Reglas |
|---|---|---:|
| Appx | Enabled | 110 |
| Exe | Enabled | 6 |
| Msi | Enabled | 3 |
| Script | Enabled | 5 |
| Dll | NotConfigured | 0 |

Total 124 reglas. EXE y scripts: permitir Windows y Program Files, administradores y GG-IT sin restricción AppLocker de ruta; excluir Temp, Tasks y System32\Tasks de la regla Windows general. MSI: caché Windows Installer, administradores y GG-IT. Appx: inventario de aplicaciones existentes por editor/producto; excluir Store, DesktopAppInstaller y StorePurchaseApp de la lista general. Dos excepciones de editor/producto/binario para Defender AI y DefenderSessionHelper. Hash para script regional.

## Evolución
- v2 MSI; v3 scripts; v4 Appx y auditoría (121 reglas).
- v5–v6 compatibilidad Defender (123 reglas).
- v7 excepciones de rutas escribibles y simulaciones.
- v8 MSI en aplicación; v9 EXE y Appx; v10 scripts; v11 hash regional.

## Validación
Miriam: MSI 8007, EXE 8004, Store y WinGet 8022, CMD 8007; calculadora 8020 y whoami de sistema 8002. Marta: MSI 8005, EXE 8002, Store/WinGet 8020, CMD 8005. Defender activo tras aplicación; comprobación acotada, no auditoría exhaustiva.

Copias GPO antes de aplicación y final v11 en C:\Backups\GPO; snapshots coordinados PRE-APPLOCKER-ENFORCEMENT. Restauración no ensayada. No publicar copias completas sin revisión.

## Límites
Otros usuarios estándar fuera de GG-IT también quedan restringidos. No es una política de denegación exclusiva por grupo FEOE. No garantiza impedir todas las instalaciones; DLL no configurada y rutas escribibles no auditadas exhaustivamente. OneDrive por usuario quedó restringido. Las reglas de AppLocker no conceden privilegios administrativos. PowerShell puede usar ConstrainedLanguage en lugar de bloquear todos los scripts.
