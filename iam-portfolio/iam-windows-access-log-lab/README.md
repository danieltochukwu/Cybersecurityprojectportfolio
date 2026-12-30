# Windows Access and Log Investigation Lab

A practice lab for **NairaFlow**, a fictional fintech, run on one Windows computer with test accounts.

## Skills practised
Local users and groups, NTFS permissions, least privilege, Mover and Leaver processes, Windows sign-in logs, PowerShell.

## Design

| User | Start role | Change |
|---|---|---|
| NF-Amaka | Finance | Leaves (account disabled) |
| NF-Chidi | HR | Moves to Finance |

Each department folder allows only its own group, administrators and the system.

## Test results

| Test | Expected | Result |
|---|---|---|
| Chidi opens Finance after the move | Allowed | **Allowed** (`notes.txt` listed) |
| Chidi opens HR after the move | Denied | **Denied** (Access is denied) |
| Amaka's account after the Leaver step | Disabled | **Disabled** (`Enabled: False`) |
| Amaka signs in after leaving | Blocked | **Blocked** (event 4625, `0xC0000072`) |

## Sign-in log findings

| Order | User | Event ID | Logon type | SubStatus | Meaning |
|---|---|---|---|---|---|
| 1 | NF-Chidi | 4624 | 2 | (empty) | Successful sign-in |
| 2 to 5 | NF-Amaka | 4625 | 2 | 0xC000006A | Wrong password (4 attempts) |
| 6 | NF-Amaka | 4624 | 2 | (empty) | Successful sign-in |
| 7 | NF-Amaka | 4625 | 2 | 0xC0000072 | Account disabled |

## Investigation report
- **What I saw:** Four failed sign-ins for NF-Amaka, followed by a successful one. A later attempt was blocked because the account was disabled.
- **Cause:** My own deliberate tests.
- **Why it would matter in a real company:** Several failures followed by a success can mean someone guessed the password.
- **What I would do:** Confirm with the user, check the source and timing, end sessions and reset the password if suspicious, require MFA and keep monitoring. For a disabled account, find out who is still trying to use it.

## Problems I solved
- PowerShell could not find the script until I ran it from the correct folder.
- Windows blocked the unsigned script, so I reviewed it, unblocked it and allowed scripts for that session only.
- A "File Not Found" message was not proof of denial, so I tested the file directly and got "Access is denied".

## Run it
Open Windows PowerShell as Administrator in the script folder:

```powershell
Unblock-File .\NairaFlowLab.ps1
Set-ExecutionPolicy -Scope Process Bypass
.\NairaFlowLab.ps1 -Step Setup
```
Then run the `Mover`, `Leaver`, `Logs` and `Cleanup` steps.

## Files
- `NairaFlowLab.ps1`: the lab script
- `signin-report.csv`: the exported sign-in events

## Limitations
Local accounts on one computer, not Active Directory or a cloud identity provider.<img width="975" height="502" alt="cmd 1" src="https://github.com/user-attachments/assets/7a53fde8-665c-4f45-801c-f559d78ed9a8" />
<img width="974" height="496" alt="logs" src="https://github.com/user-attachments/assets/7b6c38d2-ff63-4164-9269-513290f48fff" />
<img width="965" height="499" alt="ps1 for run as amaka failed" src="https://github.com/user-attachments/assets/8cf0199e-fbb4-40df-8844-006c6084eb5e" />
<img width="961" height="503" alt="cmd 2 with access denied" src="https://github.com/user-attachments/assets/51c40ddd-cba8-44bc-a3d4-ca4e57e17f49" />
