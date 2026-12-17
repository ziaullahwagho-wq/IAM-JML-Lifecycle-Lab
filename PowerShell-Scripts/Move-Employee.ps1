Import-Module ActiveDirectory

$Username = "usman.ali"
$OldGroup = "GG-IT-Department"
$NewGroup = "GG-HR-Department"

try {
    # Update employee department and job title
    Set-ADUser -Identity $Username `
        -Department "HR" `
        -Title "HR Officer" `
        -ErrorAction Stop

    # Add employee to new department group
    Add-ADGroupMember -Identity $NewGroup `
        -Members $Username `
        -ErrorAction Stop

    # Remove employee from old department group
    Remove-ADGroupMember -Identity $OldGroup `
        -Members $Username `
        -Confirm:$false `
        -ErrorAction Stop

    Write-Host "Employee successfully moved to HR!" -ForegroundColor Green
}
catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}