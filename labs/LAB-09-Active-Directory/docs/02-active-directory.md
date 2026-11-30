# Active Directory y DNS
Instalación: `Install-WindowsFeature -Name AD-Domain-Services -IncludeManagementTools`. Promoción: `Install-ADDSForest -DomainName "ad.indielabel.test" -DomainNetbiosName "INDIELABEL" -InstallDns:$true`.

Zona inversa 57.168.192.in-addr.arpa, PTR .10 hacia srv-ad-01.ad.indielabel.test. Servicios NTDS, DNS, Netlogon y KDC comprobados.

| OU | Grupo global de seguridad | Usuarios |
|---|---|---|
| Departamento IT | GG-IT | marta, rita, pedro |
| FEOE | GG-FEOE | miriam, sol, juan |
| Equipos | — | PC-CLIENTE-01, PC-CLIENTE-02 |

Usuarios estándar, cambio de contraseña inicial obligatorio. No se asignan privilegios administrativos a IT por pertenecer al grupo.

Validación: `Get-ADDomain`, `Get-ADForest`, `Get-ADDomainController`, `Get-ADGroupMember`. En clientes: `nslookup -type=SRV _ldap._tcp.dc._msdcs.ad.indielabel.test`, `nltest /dsgetdc:ad.indielabel.test`, `Test-ComputerSecureChannel -Verbose`.

Unión del segundo cliente prevista directamente en OU Equipos mediante `Add-Computer -DomainName "ad.indielabel.test" -OUPath "OU=Equipos,DC=ad,DC=indielabel,DC=test" -Credential "INDIELABEL\Administrador" -Restart`. El usuario confirmó el avance; no se conservó aquí la salida del canal seguro del segundo cliente.
