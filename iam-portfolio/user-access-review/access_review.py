"""User Access Review: finds risky accounts in a CSV list of users."""

import csv                      # reads and writes spreadsheet-style files
from datetime import date       # lets us work with dates

REVIEW_DATE = date(2026, 12, 25)  # the day this review is "run"
INACTIVE_DAYS = 90                # unused this long counts as inactive


def check_user(user):
    """Return a list of (risk level, problem, action) for one account."""
    # A disabled account cannot be used to log in, so we skip it
    if user["account_status"] == "disabled":
        return []

    findings = []

    # 1. Person has left, but the account still works
    if user["employment_status"] == "left":
        findings.append(("High", "Leaver still has an enabled account",
                         "Disable the account"))

    # 2. No multi-factor authentication (worse if the user is an admin)
    if user["mfa_enabled"] == "no":
        level = "High" if user["role"] == "admin" else "Medium"
        findings.append((level, "MFA is not enabled", "Enforce MFA"))

    # 3. Admin rights outside the IT department (least privilege)
    if user["role"] == "admin" and user["department"] != "IT":
        findings.append(("High", "Admin rights outside IT",
                         "Confirm the need or remove admin rights"))

    # 4. Account has not been used for a long time
    last_login = date.fromisoformat(user["last_login"])
    if (REVIEW_DATE - last_login).days > INACTIVE_DAYS:
        findings.append(("Medium", "Inactive for over 90 days",
                         "Confirm with manager, then disable"))

    return findings


# Open the user list and check every account
with open("users.csv", newline="") as file:
    users = list(csv.DictReader(file))

report = []
for user in users:
    for level, problem, action in check_user(user):
        report.append([user["username"], level, problem, action])

# Put High risks at the top
report.sort(key=lambda row: row[1] != "High")

# Save the results to a new CSV file
with open("findings.csv", "w", newline="") as file:
    writer = csv.writer(file)
    writer.writerow(["username", "risk", "finding", "recommended_action"])
    writer.writerows(report)

# Show a summary on screen
print(f"Reviewed {len(users)} accounts and found {len(report)} issues:\n")
for username, level, problem, action in report:
    print(f"[{level}] {username}: {problem} -> {action}")
