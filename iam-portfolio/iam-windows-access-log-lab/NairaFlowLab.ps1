# NairaFlow Windows Access and Log Lab (NairaFlow is a fictional company)
# Run in "Windows PowerShell" as Administrator, on your OWN computer only.
# Usage: .\NairaFlowLab.ps1 -Step Setup   (then Mover, Leaver, Logs, Cleanup)

# The -Step value chooses which part of the lab runs. Only these words are accepted.
param(
    [Parameter(Mandatory)]
    [ValidateSet('Setup', 'Mover', 'Leaver', 'Logs', 'Cleanup')]
    [string]$Step
)

$ErrorActionPreference = 'Stop'                      # Stop at the first error
$root   = 'C:\NairaFlowLab'                          # Folder that holds the lab files
$tag    = 'NairaFlow lab test account'               # Label so cleanup only removes OUR items
$backup = "$env:ProgramData\NairaFlowAudit.csv"      # Copy of your original audit settings
$users  = @{ 'NF-Amaka' = 'NF-Finance'; 'NF-Chidi' = 'NF-HR' }   # user = group (role)

# Refuse to run without administrator rights
$me = [Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()
if (-not $me.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    throw 'Please open PowerShell with "Run as administrator".'
}

switch ($Step) {

    'Setup' {    # JOINER: create roles, people and protected folders
        if (Test-Path $root) { throw "$root already exists. Run -Step Cleanup first." }
        auditpol /backup /file:$backup | Out-Null     # Remember current logging settings
        # Record successful and failed sign-ins (the long code means "Logon")
        auditpol /set /subcategory:"{0CCE9215-69AE-11D9-BED3-505054503030}" /success:enable /failure:enable | Out-Null
        New-Item -ItemType Directory -Path $root | Out-Null

        foreach ($name in $users.Keys) {
            $group = $users[$name]
            New-LocalGroup -Name $group -Description $tag | Out-Null
            # Ask for the password, so it is never written inside the script
            $pw = Read-Host "Choose a test password for $name" -AsSecureString
            New-LocalUser -Name $name -Password $pw -Description $tag | Out-Null
            Add-LocalGroupMember -SID 'S-1-5-32-545' -Member $name    # Normal "Users" group
            Add-LocalGroupMember -Group $group -Member $name          # Give the job role

            # One folder per department
            $folder = Join-Path $root ($group -replace 'NF-', '')
            New-Item -ItemType Directory -Path $folder | Out-Null
            Set-Content -Path "$folder\notes.txt" -Value "Fictional $group data"
            # LEAST PRIVILEGE: remove inherited access, then allow only
            # Administrators (S-1-5-32-544), Windows itself (S-1-5-18) and the role
            icacls $folder /inheritance:r /grant:r "*S-1-5-32-544:(OI)(CI)F" "*S-1-5-18:(OI)(CI)F" "$env:COMPUTERNAME\${group}:(OI)(CI)M" | Out-Null
        }
        Write-Host 'Joiner step done.'
    }

    'Mover' {    # Chidi moves from HR to Finance: REMOVE old access, then ADD new
        Remove-LocalGroupMember -Group 'NF-HR' -Member 'NF-Chidi'
        Add-LocalGroupMember -Group 'NF-Finance' -Member 'NF-Chidi'
        Write-Host 'Chidi moved. Open a NEW session for him to see the change.'
    }

    'Leaver' {   # Amaka leaves: disable the account (do not delete it yet)
        Disable-LocalUser -Name 'NF-Amaka'
        Get-LocalUser -Name 'NF-Amaka' | Format-Table Name, Enabled
    }

    'Logs' {     # Read sign-ins: 4624 = success, 4625 = failure
        $events = Get-WinEvent -FilterHashtable @{ LogName = 'Security'; Id = 4624, 4625; StartTime = (Get-Date).AddDays(-1) }
        $report = foreach ($e in $events) {
            # Turn the event into a simple name/value list
            $data = @{}
            ([xml]$e.ToXml()).Event.EventData.Data | ForEach-Object { $data[$_.Name] = $_.'#text' }
            if ($data.TargetUserName -like 'NF-*') {   # Keep only our test users
                [pscustomobject]@{
                    Time      = $e.TimeCreated
                    EventId   = $e.Id
                    User      = $data.TargetUserName
                    LogonType = $data.LogonType
                    SubStatus = $data.SubStatus        # Reason for a failure
                }
            }
        }
        $report | Sort-Object Time | Format-Table -AutoSize
        $report | Sort-Object Time | Export-Csv "$root\signin-report.csv" -NoTypeInformation
        Write-Host "Saved to $root\signin-report.csv"
    }

    'Cleanup' {  # Remove everything the lab created
        foreach ($u in Get-LocalUser | Where-Object Description -eq $tag) { Remove-LocalUser -Name $u.Name }
        foreach ($g in Get-LocalGroup | Where-Object Description -eq $tag) { Remove-LocalGroup -Name $g.Name }
        if (Test-Path $root) { Remove-Item $root -Recurse -Force }
        if (Test-Path $backup) {                       # Put logging back as it was
            auditpol /restore /file:$backup | Out-Null
            Remove-Item $backup
        }
        Write-Host 'Cleanup done.'
    }
}
