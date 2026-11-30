# Ejecutar como administrador local en un cliente unido al dominio.
Get-CimInstance Win32_ComputerSystem | Select-Object Name,Domain,PartOfDomain
Get-NetIPConfiguration
Resolve-DnsName -Type SRV _ldap._tcp.dc._msdcs.ad.indielabel.test
Test-ComputerSecureChannel -Verbose
Get-Service AppIDSvc | Select-Object Name,Status,StartType
gpresult /r /scope:computer
([xml](Get-AppLockerPolicy -Effective -Xml)).AppLockerPolicy.RuleCollection | Select-Object Type,EnforcementMode,@{Name='Reglas';Expression={$_.SelectNodes('*').Count}}
