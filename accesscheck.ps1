#============================================
# Username check: basic accesses and attributes
#============================================
$userName = Read-Host "Username" 

# Fetch user attributes, including 'otherMobile' and 'otherTelephone' for secondary numbers
$user = Get-QADUser $userName -IncludedProperties telephoneNumber, mobile, otherMobile, otherTelephone, PasswordLastSet
if (!$user) { 
    Write-Host "User not found!" -ForegroundColor Red
    return 
}

# 1. Extract group names quickly from DN (Distinguished Name)
$groups = $user.MemberOf | ForEach-Object { ($_ -split ',')[0] -replace '^CN=','' }

# 2. Patterns for apps/access categories (Customize these for your environment)
$apps = @{
    VPN   = @("*VPN-Users*", "*AnyConnect*", "*GlobalProtect*")
    Admin = @("*Domain Admins*", "*Server Admins*")
    Wi_Fi = @("*Corporate-WiFi*")
}

# 3. Gather account status
$status = if ($user.AccountIsDisabled) {"DISABLED"} elseif ($user.AccountIsLockedOut) {"LOCKED"} else {"ACTIVE"}

# Gather phones (Checking standard fields first, then the 'Other' arrays)
$phone = if ($user.PhoneNumber) {$user.PhoneNumber} elseif ($user.telephoneNumber) {$user.telephoneNumber} elseif ($user.otherTelephone) {$user.otherTelephone -join ', '} else {"N/A"}
$mobile = if ($user.MobilePhone) {$user.MobilePhone} elseif ($user.mobile) {$user.mobile} elseif ($user.otherMobile) {$user.otherMobile -join ', '} else {"N/A"}

# Password age count 
$pwdDays = if ($user.PasswordLastSet) { ((Get-Date) - $user.PasswordLastSet).Days } else { "N/A" }

# 4. Output User Info
Write-Host "`n=== $($user.DisplayName) [$status] ===" -ForegroundColor Cyan
Write-Host "Phone   : $phone"
Write-Host "Mobile  : $mobile"
Write-Host "Pwd Set : $($user.PasswordLastSet) (Age: $pwdDays days)"
Write-Host "-----------------------------------------" -ForegroundColor Cyan
Write-Host "Target Groups:" -ForegroundColor Yellow

# 5. Output Groups vertically and grouped by category
$foundAny = $false
foreach ($k in $apps.Keys) {
    # Find matching groups for the current category
    $match = $groups | Where-Object { $g = $_; $apps[$k] | Where-Object { $g -like $_ } } | Select-Object -Unique
    
    if ($match) {
        $foundAny = $true
        # Print category name
        Write-Host " [$k]" -ForegroundColor Green
        # Print each group in a column
        foreach ($m in $match) {
            Write-Host " - $m" -ForegroundColor White
        }
    }
}

if (!$foundAny) {
    Write-Host " None" -ForegroundColor DarkGray
}
Write-Host "=========================================`n" -ForegroundColor Cyan