# Recursos SMB y NTFS
| Recurso | Ruta | Permisos SMB |
|---|---|---|
| IT$ | C:\Recursos\IT | GG-IT: Change; administradores: Full |
| FEOE$ | C:\Recursos\FEOE | GG-FEOE: Change; administradores: Full |
| Usuarios$ | C:\Recursos\Usuarios | GG-IT y administradores: Full |

NTFS: grupos departamentales Modify en sus recursos, SYSTEM y administradores Full, herencia externa retirada. En Usuarios: GG-IT RX y AD únicamente en raíz, CREATOR OWNER Full heredable solo a descendientes, SYSTEM y administradores Full. Las carpetas personales comprobadas conceden acceso a su titular, no al resto del grupo.

ABE habilitada en Usuarios$. El sufijo $ oculta el recurso de la enumeración ordinaria, no sustituye permisos. ABE tampoco constituye autorización.

C: se utiliza por disponer de un único disco virtual. En producción separar datos y sistema, establecer copias externas y ensayar restauraciones.

Marta pudo escribir en IT$ y recibió acceso denegado en FEOE$. Miriam pudo escribir en FEOE$ y recibió acceso denegado en IT$ y Usuarios$. Marta no pudo acceder a la carpeta de Pedro.
