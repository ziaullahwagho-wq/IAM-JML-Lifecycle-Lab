
Import-Module ActiveDirectory

# Employee information
$FirstName  = "Usman"
$LastName   = "Ali"
$Username   = "usman.ali"
$Department = "IT"
$JobTitle   = "IT Support Officer"
$GroupName  = "GG-IT-Department"

# Active Directory OU
$OU = "OU=Users,OU=IAM-Lab,DC=corp,DC=local"

# Check whether user already exists
$ExistingUser = Get-ADUser -Filter "SamAccountName -eq '$Username'"

if ($ExistingUser) {
    Write-Host "User already exists. No changes made." -ForegroundColor Yellow
    return
}

# Ask for a password securely
$Password = Read-Host "Enter temporary password" -AsSecureString

try {
    # Create employee account
    New-ADUser `
        -Name "$FirstName $LastName" `
        -GivenName $FirstName `
        -Surname $LastName `
        -SamAccountName $Username `
        -UserPrincipalName "$Username@corp.local" `
        -Department $Department `
        -Title $JobTitle `
        -Path $OU `
        -AccountPassword $Password `
        -Enabled $true `
        -ChangePasswordAtLogon $true

    # Add employee to department group
    Add-ADGroupMember -Identity $GroupName -Members $Username

    Write-Host "Employee created successfully!" -ForegroundColor Green
    Write-Host "Username: $Username"
    Write-Host "Department: $Department"
    Write-Host "Job Title: $JobTitle"
    Write-Host "Group: $GroupName"
}
catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}
