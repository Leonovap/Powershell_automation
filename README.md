# AD Single User Quick Audit (Quest ActiveRoles)

A PowerShell script designed to quickly fetch and display essential Active Directory user information, including account status, contact details (parsing standard and "Other" fields), password age, and specific categorized group memberships. Designed for service desk for cases when Qest gui is not working.

## Requirements & Target System

*   **Target System:** Active Directory managed via **Quest ActiveRoles Server (ARS)**.
*   **Prerequisites:** You must have the Quest ActiveRoles Management Shell installed and the module loaded in your PowerShell session.
    ```powershell
    Add-PSSnapin Quest.ActiveRoles.ADManagement
    ```

## Run script
1. Clone or download the script.(or just copy-paste it whatever)
2. Run the script in your PowerShell console.
3. When prompted with `Username:`, enter the `sAMAccountName` (or Name) of the target user.
4. The script will output a clean, color-coded summary in the console.

### Customizing App/Group Categories
Before using it in your production environment, edit the `$apps` hashtable inside the script. You can define your own categories and map them to group name patterns using wildcards (`*`).
```powershell
$apps = @{
    VPN   = @("*VPN-Users*", "*AnyConnect*")
    Admin = @("*Domain Admins*", "*Server Admins*")
    Wi_Fi = @("*Corporate-WiFi*")
}

---------

## Morning Routine Script (`startup.bat`)

Instead of manually clicking through your bookmarks every morning, this repository includes a simple batch script to bootstrap your daily workflow.
Watch out for company scritp execution policy(probably better to start from your corporative OneDrive)
### What it does
It automatically launches all your necessary daily tabs (ServiceNow, Password Manager, Wallboards, etc.) in your default browser. 

It intentionally includes `timeout` pauses between launches. This is done to:
1. Prevent your browser from freezing while trying to render 10 heavy tabs simultaneously.
2. Allow your Single Sign-On (SSO) or VPN to authenticate properly before opening subsequent secure links.

### How to use & customize
1. Right-click `startup.bat` and select **Edit**.
2. Replace the placeholder `https://...` URLs with links for the actual tools you use.
3. Adjust the `timeout /t X` values (where X is seconds) depending on how fast your PC and network are(Especially important for SSO).
4. Double-click `startup.bat` to run it. 
