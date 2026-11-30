# GPO-GLOBAL-ConfiguracionRegional
Vinculada a la raíz del dominio. Preferencias de usuario > Configuración del Panel de control > Opciones regionales: español (España), campos activados, no aplicar una sola vez.

Las preferencias corrigieron cultura, pero no teclado ni ubicación. Se añadió script PowerShell de inicio de sesión en SYSVOL, autorizado mediante regla hash AppLocker v11 para Everyone.

Comprobación con Miriam: cultura es-ES, lista de idiomas es-ES, teclado 0C0A:0000040A, GeoId 217. No se acredita cambio del idioma de interfaz ni de la configuración regional del sistema. Modificar el script exige revisar su hash.
