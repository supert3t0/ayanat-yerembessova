$ErrorActionPreference = 'Stop'

# Successful interactive, unlock, remote-interactive and cached-interactive logons.
$start = (Get-Date).AddDays(-30)
$events = Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4624
    StartTime = $start
} -ErrorAction Stop

$rows = foreach ($event in $events) {
    [xml]$xml = $event.ToXml()
    $data = @{}
    foreach ($item in $xml.Event.EventData.Data) {
        $data[$item.Name] = [string]$item.'#text'
    }

    $type = [string]$data['LogonType']
    $username = [string]$data['TargetUserName']

    if ($type -in @('2','7','10','11','12') -and
        $username -and $username -ne 'SYSTEM' -and
        $username -notmatch '\$$' -and $username -ne 'ANONYMOUS LOGON') {
        [PSCustomObject]@{
            Source    = 'Windows'
            Username  = $username
            Computer  = $event.MachineName
            LoginTime = $event.TimeCreated.ToUniversalTime().ToString('o')
            OS        = (Get-CimInstance Win32_OperatingSystem).Caption
            SourceIP  = [string]$data['IpAddress']
            LogonType = $type
        }
    }
}

@($rows) | ConvertTo-Json -Depth 3 -Compress
