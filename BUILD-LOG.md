# Build Log — Team 07

**Project:** Shanyrak Accounting  
**Variant:** 1

## Week 1 — 13 December 2026

### Nuraly Kuspek

- Cloned the team repository.
- Reviewed the project architecture.
- Prepared the initial decision log.
- Documented the shared storage and local backup decisions.
- Created the initial build log.

### Nurbolat Adilkhan

- Created the repository and the folders (docs, scripts, runbooks, evidence).
- Started the Linux and Windows virtual machines in one NAT Network and checked that they ping each other. The results are in evidence/.
- Wrote docs/architecture.md with the network diagram.
- Installed Ubuntu Server 24.04 in a new virtual machine, connected it to the Windows node in the same NAT Network and redid the ping evidence on it.

### Temirlan Bostan

- Allowed ICMP ping in the Windows firewall on the Windows node.
- Checked the ping between the Windows and Linux nodes in both directions and saved the screenshots in evidence/ (m1-ping-linux-to-win.png and m1-ping-win-to-linux.png).

### Next Steps

- Prepare the hardware standard.
- Research equipment prices in KZT.
- Prepare backup and recovery runbooks.
- Document the deployment walkthrough.

## Week 2 — 14–25 December 2026

### Nuraly Kuspek

- Prepared the hardware standard for 12 employees.
- Researched equipment prices from Kazakhstan retailers.
- Selected office computers, monitors, a Linux server and backup drives.
- Calculated the total procurement budget in KZT.
- Added decisions 004, 005 and 006 covering SSH, group permissions and weekly external backups.
- Updated the project documentation.

### Nurbolat Adilkhan

- Updated Linux documentation to use Ubuntu Server 24.04.
- Added Bash onboarding and inventory scripts.
- Added evidence of script testing to the repository.

### Temirlan Bostan

- Reinstalled Windows 11 Pro on his Windows VM after its local password expired.
- Ran onboard.ps1 with -LocalOnly: it created the group, the user and the folder.
- Ran onboard.ps1 a second time: it reported that the user already exists and changed nothing.
- Ran inventory.ps1 with -LocalOnly: it printed the row for WIN-BOSTAN.
- Added the Windows scripts and the test evidence to the repository.

### Problems and fixes

- The project initially referenced Debian, but the team moved to Ubuntu Server 24.04 LTS.
- The hardware standard and decision log were updated to match the selected Linux operating system.

### Next Steps

- Verify Windows onboarding and inventory scripts.
- Test communication between both nodes using SSH.
- Test repeated onboarding commands.
- Collect the combined inventory CSV.
- Prepare for the Milestone 2 demonstration.
