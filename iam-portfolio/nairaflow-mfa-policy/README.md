# NairaFlow MFA Policy

> A practice project. NairaFlow is a **fictional** 50-person Nigerian fintech. This policy has not been deployed in a real company.

## Purpose
A password alone can be guessed or stolen. Multi-factor authentication (MFA) asks for at least **two different kinds of proof**:

- Something you **know** (password, PIN)
- Something you **have** (phone, security key)
- Something you **are** (fingerprint, face)

## 1. Who must use MFA
Everyone who has a NairaFlow account: all staff, administrators, contractors and temporary workers, on every company system.

## 2. Approved methods

| User | Approved | Not allowed |
|---|---|---|
| Administrators | Passkeys or FIDO2 security keys, unlocked with a PIN or biometric | SMS, email codes, push approvals, authenticator codes |
| Other staff | Passkeys (preferred), or an authenticator app (number matching for push prompts) | SMS and email codes |

## 3. Lost device and recovery
1. Report a lost or stolen device to the IAM team **immediately**, by phone or in person.
2. The IAM team removes that device's sign-in method, ends active sessions and resets the password if needed.
3. The IAM team confirms the person's identity before registering a new method.
4. Administrators keep a **second security key** and **recovery codes**, stored securely and separately from their main device.

## 4. Suspicious prompts
If you get a sign-in prompt or code you did not ask for:
1. **Do not approve it** and do not share any code.
2. Deny or report it.
3. Tell the IAM team **immediately**.
4. Change your password, using the official site or app only.

The IAM team will check the sign-in logs, end unknown sessions and secure the account.

## Exceptions and review
Any exception needs written approval from the IAM lead and an end date. This policy is reviewed once a year.
