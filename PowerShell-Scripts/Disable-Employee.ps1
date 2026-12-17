Import-Module ActiveDirectory

$Username = "usman.ali"
$DisabledOU = "OU=Disabled Users,OU=IAM-Lab,DC=corp,DC=local"

try {
    # Find employee account
    $User = Get-ADUser -Identity $Username -ErrorAction Stop

    # Disable employee account immediately
    Disable-ADAccount -Identity $Username -ErrorAction Stop

    # Remove all department group memberships except primary group
    $Groups = Get-ADPrincipalGroupMembership -Identity $Username |
        Where-Object { $_.Name -ne "Domain Users" }

    foreach ($Group in $Groups) {
        Remove-ADGroupMember -Identity $Group `
            -Members $Username `
            -Confirm:$false `
            -ErrorAction Stop
    }

    # Move account to Disabled Users OU
    Move-ADObject -Identity $User.DistinguishedName `
        -TargetPath $DisabledOU `
        -ErrorAction Stop

    Write-Host "Employee successfully disabled and moved!" -ForegroundColor Green
}
catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}