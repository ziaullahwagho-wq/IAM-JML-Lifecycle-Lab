# IAM Joiner-Mover-Leaver (JML) Lifecycle Management Lab

## 1. Project Overview

This project demonstrates a practical Identity and Access Management (IAM) lab using Microsoft Active Directory, Windows Server 2022, Windows 11, PowerShell, NTFS permissions, and SMB file sharing.

The primary objective is to implement and validate the Joiner-Mover-Leaver (JML) lifecycle, Role-Based Access Control (RBAC), access reviews, access revocation, and Windows security auditing in a simulated corporate environment.

## 2. Lab Environment

| Component | Configuration |
|---|---|
| Host Operating System | Windows 11 |
| Virtualization | VMware Workstation 17 |
| Server Operating System | Windows Server 2022 |
| Client Operating System | Windows 11 |
| Active Directory Domain | corp.local |
| Domain Controller | IAM-DC01 |
| Domain Controller IP | 192.168.42.10 |
| Client IP | 192.168.42.20 |
| Network | VMware NAT |
| Directory Service | Active Directory Domain Services |
| Scripting | PowerShell |
| File System | NTFS |
| File Sharing | SMB |

## 3. Active Directory Structure

Created a dedicated organizational unit named `IAM-Lab` with the following child OUs:

- Users
- Groups
- Departments
- Service Accounts
- Disabled Users
- Computers

### Security Groups

- GG-IT-Department
- GG-HR-Department
- GG-Finance -Department
- GG-Managers
- GG-IT-Admins

Global Security groups were used to implement department-based access control.

## 4. Joiner-Mover-Leaver (JML) Implementation

### Joiner Process

Implemented new employee account provisioning.

Activities:
- Created employee accounts in Active Directory.
- Assigned department and job title attributes.
- Added employees to appropriate security groups.
- Developed `New-Employee.ps1` for automated user provisioning.

### Mover Process

Implemented an employee department transfer scenario.

Example:
- Employee: Usman Ali
- Previous Department: IT
- New Department: HR
- Previous Job Title: IT Support Officer
- New Job Title: HR Officer

Activities:
- Updated department and job title.
- Added the employee to the HR security group.
- Removed the employee from the previous IT security group.
- Verified updated group membership.

Script: `Move-Employee.ps1`

### Leaver Process

Implemented employee offboarding.

Activities:
- Disabled the employee account.
- Removed department-specific group memberships.
- Moved the account to the Disabled Users OU.
- Verified account status and location.

Script: `Disable-Employee.ps1`

## 5. Role-Based Access Control (RBAC)

Created department-specific folders on the Domain Controller:

- `C:\DepartmentShares\IT`
- `C:\DepartmentShares\HR`
- `C:\DepartmentShares\Finance`

Configured NTFS Modify permissions for the corresponding department security groups and shared the parent folder through SMB.

### RBAC Validation Results

| User | Department | Own Folder | Other Department Folders |
|---|---|---|---|
| Nabeel Ahmed | IT | Allowed | Denied |
| Sara Khan | HR | Allowed | Denied |
| Ahsan Ullah | Finance | Allowed | Denied |

Verified access through Windows 11 File Explorer and documented the results with screenshots.

## 6. Access Review and Recertification

Created an Access Review Register in Excel.

The register documents:
- Employee identity
- Department
- Assigned security group
- Access review decision
- Reviewer (simulated lab reviewer)
- Review date
- Review remarks

Tested both access retention and access revocation scenarios.

## 7. Access Revocation Validation

Created a temporary test account:

- Employee: Test Revocation User
- Username: `test.revocation`
- Assigned Group: `GG-Finance -Department`

Validation steps:
1. Added the test user to the Finance security group.
2. Verified that Finance folder access was allowed.
3. Removed the user from the Finance security group.
4. Signed in with a fresh user session and verified that Finance folder access was denied.
5. Disabled the test account after completing the test.

This demonstrated that access was controlled through security group membership and could be revoked by removing the user's group membership.

## 8. Windows Security Auditing

Configured Advanced Audit Policy through Group Policy.

Enabled:
- Audit User Account Management — Success
- Audit Security Group Management — Success

Verified relevant Security Event IDs:

| Event ID | Description |
|---|---|
| 4720 | User account created |
| 4725 | User account disabled |
| 4728 | Member added to a security-enabled global group |
| 4729 | Member removed from a security-enabled global group |

Exported Security events and filtered JML-related records into CSV reports.

## 9. Audit Evidence and Reports

The `Audit-Logs` folder contains:

- `JML-Audit-Log.csv`
- `Joiner-Nabeel-Audit.csv`
- `Mover-Usman-Audit.csv`
- `Consolidated-JML-Report.csv`
- `Windows-Security-Audit-Events.csv`
- `JML-Security-Audit-Report.csv`
- `RBAC-Access-Review-Report.csv`

These files contain lab evidence and captured account states. Some records were created from previously verified PowerShell output rather than original event timestamps.

## 10. Screenshots

Screenshots are organized under the `Screenshots` directory, including:

- RBAC allow and deny tests
- Department folder access validation
- Access revocation test
- Disabled account evidence

## 11. Project Learning Outcomes

Through this lab, the following practical IAM concepts were implemented:

- Active Directory administration
- User provisioning and deprovisioning
- Joiner-Mover-Leaver lifecycle management
- PowerShell automation
- Group-based access control
- NTFS permissions and SMB sharing
- Access reviews and recertification
- Access revocation
- Windows security auditing
- Audit evidence collection and reporting

## 12. Important Lab Notes

This is a simulated learning environment built using virtual machines. Employee identities, reviewer decisions, and access scenarios are fictional and intended for educational demonstration.

The lab demonstrates core IAM lifecycle and access-control processes; it is not a production deployment.

## 13. Author

**IAM JML Lifecycle Management Lab**

Technologies: Microsoft Active Directory | Windows Server 2022 | PowerShell | Windows 11 | NTFS | SMB | VMware Workstation 17