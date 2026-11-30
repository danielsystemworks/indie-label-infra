# Ejecutar en el DC con permisos administrativos. Solo consultas.
Get-ADDomain
Get-Service NTDS,DNS,Netlogon,KDC
Get-ADOrganizationalUnit -Filter * | Select-Object Name,DistinguishedName
Get-ADGroupMember GG-IT
Get-ADGroupMember GG-FEOE
Get-ADComputer -Filter * | Select-Object Name,DistinguishedName
Get-GPO -All | Select-Object DisplayName,GpoStatus
foreach ($share in @('IT$','FEOE$','Usuarios$')) { Get-SmbShareAccess -Name $share }
Get-SmbShare -Name 'Usuarios$' | Select-Object Name,Path,FolderEnumerationMode
