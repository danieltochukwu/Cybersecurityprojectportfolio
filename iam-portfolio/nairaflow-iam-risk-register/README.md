# NairaFlow IAM Risk Register

A beginner Identity and Access Management (IAM) practice project. NairaFlow is a **fictional** 50-person Nigerian fintech. No real company or personal data is used.

## Objective
Identify identity-related risks, score them, and recommend controls.

## Method
- Score = Likelihood (1 to 5) x Impact (1 to 5)
- High: 15 or more. Medium: 8 to 14. Low: below 8.
- Scores are judgement-based estimates, not measured data.

## Results

| ID | Asset | Vulnerability | Score | Rating | Control |
|---|---|---|---|---|---|
| R1 | Payroll data | Finance admin has no MFA | 20 | High | Require MFA, preferably a passkey or authenticator app |
| R2 | Customer records | Former employee's account is still active | 20 | High | Disable on exit day, end sessions, keep logs |
| R3 | Admin console | Shared admin password | 16 | High | Individual admin accounts with MFA; vault any shared secrets |
| R4 | Source code | Staff member keeps old access after changing roles | 12 | Medium | Remove old access at every role change; quarterly access review |
| R5 | Identity system | No backup (break-glass) admin account | 10 | Medium | Secured, monitored emergency admin account, tested regularly |

## What I would fix first
R1 and R2 (both 20). MFA on the finance admin blocks most attacks that rely on a stolen password alone, and disabling the leaver's account closes an open door at little cost. The shared admin password (R3) comes next.

## Concepts applied
CIA triad, least privilege, Joiner-Mover-Leaver, MFA, defense in depth.

## Files
- `NairaFlow_IAM_Risk_Register.xlsx`: the full register, including threats and CIA mapping

## Next steps
Test the MFA and leaver controls in a free lab environment.
