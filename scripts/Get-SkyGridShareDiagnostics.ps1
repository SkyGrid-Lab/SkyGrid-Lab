$ErrorActionPreference = 'Continue'

'--- SHARE ACCESS ---'
Get-SmbShareAccess -Name 'Share Drive' | Format-Table -AutoSize

'--- NTFS ACCESS ---'
(Get-Acl 'D:\Shares\Share Drive').Access |
    Select-Object IdentityReference, FileSystemRights, AccessControlType, IsInherited, InheritanceFlags, PropagationFlags |
    Format-Table -AutoSize

'--- SMB SESSIONS ---'
Get-SmbSession |
    Select-Object ClientComputerName, ClientUserName, Dialect, NumOpens, SecondsIdle, Encrypted, Signed |
    Format-Table -AutoSize

'--- SERVER CONFIG ---'
Get-SmbServerConfiguration |
    Select-Object EnableSMBQUIC, EncryptData, RequireSecuritySignature, EnableMultiChannel, EnableLeasing |
    Format-List

'--- NETWORK ---'
Get-NetAdapter | Where-Object Status -eq 'Up' |
    Select-Object Name, InterfaceDescription, LinkSpeed |
    Format-Table -AutoSize
Get-NetAdapterStatistics |
    Select-Object Name, ReceivedBytes, SentBytes, ReceivedDiscardedPackets, OutboundDiscardedPackets |
    Format-Table -AutoSize

'--- VOLUME ---'
Get-Volume -DriveLetter D |
    Select-Object DriveLetter, FileSystemLabel, HealthStatus, OperationalStatus, SizeRemaining, Size |
    Format-List
