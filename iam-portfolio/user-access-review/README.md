# User Access Review

A small Python tool that checks a list of user accounts for common access risks.

## What it flags
- Leavers whose accounts are still enabled
- Accounts without MFA
- Admin rights outside IT
- Accounts unused for more than 90 days

## Run it
    python access_review.py

It reads `users.csv`, prints the issues and saves them to `findings.csv`. No extra installs needed.

## Limitations
The data is made up, the review date is fixed in the code, and "only IT may be admin" is a simplified rule.

Built with AI assistance.
