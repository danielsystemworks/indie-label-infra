# GPO-IT-RedireccionCarpetas
Vinculada a OU Departamento IT. Configuración de usuario > Directivas > Configuración de Windows > Redirección de carpetas.

Escritorio y Documentos: básica, crear carpeta para cada usuario bajo `\\SRV-AD-01\Usuarios$`. Mover contenido activado; derechos exclusivos desactivados para permitir administración y copias; conservar ubicación al retirar directiva.

Pedro: Desktop y Documents bajo Usuarios$\pedro. Marta: rutas equivalentes. Miriam: carpetas locales C:\Users\miriam, sin GPO IT.

Pedro creó archivos en cliente 01; cliente 02 recuperó ambos y creó prueba-cliente02.txt. Cliente 01 leyó el contenido `Archivo creado desde PC-CLIENTE-02 por pedro` y confirmó hostname. No es un perfil móvil completo: se redirigen carpetas concretas.
