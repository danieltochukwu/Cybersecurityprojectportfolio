# NairaFlow Role Matrix (RBAC Design)

A practice project. NairaFlow is a **fictional** Nigerian fintech.

## Objective
Give each job role only the access it needs, and split risky tasks between different people.

## Permission levels
- **None:** no access
- **View:** read only
- **Edit:** view, create and change
- **Approve:** view and approve, but not create

## Role matrix
| Role | CRM | Source Code | Payments | Vendor List | Employee Files | Admin Console |
|---|---|---|---|---|---|---|
| Sales Officer | Edit | None | None | None | None | None |
| Developer | None | Edit | None | None | None | None |
| Finance Officer | None | None | Edit | Edit | None | None |
| Finance Manager | None | None | Approve | Approve | None | None |
| HR Officer | None | None | None | None | Edit | None |
| IT Admin | None | None | None | None | None | Edit |

## Separation of duties
| Area | Rule | Why |
|---|---|---|
| Payments | Finance Officer prepares, Finance Manager approves | Stops one person sending money alone |
| Vendors | Finance Officer adds, Finance Manager approves | Stops fake vendors being paid |
| Admin access | IT Admin needs written approval from a second person to change roles; no self-granting | Stops an admin quietly giving themselves access |

## Least privilege
| Access | Rule |
|---|---|
| Developer access to live systems | Only for an approved fix; expires after 2 hours |
| IT Admin elevated rights | Separate admin account, used only for admin tasks |
| Interns and temporary staff | View only where needed, with an end date |
| All roles | Access reviewed every 3 months and at every role change |

## Limitations
A simplified design that has not been implemented or tested in a real system.

## Files
- `NairaFlow_Role_Matrix.xlsx`
