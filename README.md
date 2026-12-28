# osarch-capstone-team07

**Team:** Team 07

**Members:** Adilkhan Nurbolat, Bostan Temirlan, Kuspek Nuraly

**Variant:** 1 — Shanyrak Accounting

**Course:** Operating System Architecture

## Project Overview

Shanyrak Accounting is an office of 12 people: 8 accountants, 2 auditors, 1 office manager and 1 partner. Their 1C database is on one accountant's desktop and backups are made only when somebody remembers.

We are building a small office network with an Ubuntu Server 24.04 LTS file server and a Windows 11 workstation. The project includes centralized file storage, user management, inventory scripts and nightly backups to a second disk.

An additional weekly backup will be stored on an external drive in a separate location. Nothing goes to the cloud because the client asked for that.

## Who does what

- Nurbolat: the repository, the Linux node, the shared folder, the backup disk, the backup job and Linux scripts.
- Temirlan: the Windows node, the network drive, and the onboarding and inventory scripts for Windows.
- Nuraly: the hardware standard, the runbooks, the decision log, the build log and the deployment walkthrough.

## Where things are

- [Architecture](docs/architecture.md) — the machines and the network.
- [Decision Log](docs/decisions.md) — our technical choices and reasons.
- [Hardware Standard](docs/hardware-standard.md) — equipment for 12 employees, server specifications, prices and procurement budget.
- [Build Log](BUILD-LOG.md) — who did what each week.
- [Scripts](scripts/) — Linux and Windows onboarding and inventory scripts.
- [Evidence](evidence/) — screenshots and test results.
- [Runbooks](runbooks/) — troubleshooting and recovery documentation (planned for Milestone 3).

## Milestone 1

- Repository structure created.
- Network architecture documented.
- Initial technical decisions documented.
- Communication between Linux and Windows tested.
- Ping evidence saved.

## Milestone 2

- Linux onboarding and inventory scripts added.
- Hardware standard prepared.
- Equipment prices researched from Kazakhstan retailers.
- Additional technical decisions documented.
- Week 2 build log updated.
- Windows scripts tested on Temirlan's Windows 11 VM in local mode (evidence/m2-windows-scripts-temirlan.png).
- Combined inventory of both nodes collected over SSH (evidence/inventory.csv).

## Hardware Budget

The proposed hardware standard includes 12 workstations, 12 monitors, a Linux file server, an internal backup disk, an external backup drive and Windows 11 Pro licenses.

| Category | Total Price (KZT) |
|---|---:|
| Workstations | 3,582,780 |
| Monitors | 495,600 |
| Linux server | 581,645 |
| Internal backup disk | 174,990 |
| External backup drive | 105,290 |
| Windows 11 Pro licenses | 1,450,800 |
| Total | 6,391,105 |

Price research date: 25 December 2026.

Detailed specifications, store links and budget limitations are available in docs/hardware-standard.md.

## Security and Backup

This is the design. SSH between the nodes works; the shared folder permissions and the backups are not set up yet.

- Group-based access permissions.
- Read-only access for auditors.
- Read and write access for accountants.
- SSH communication between nodes.
- Scheduled nightly backups.
- Weekly external backup stored separately.
- Passwords and other sensitive information must not be published in the repository.

## AI Usage

| File | Tool | Purpose |
|---|---|---|
| docs/decisions.md | ChatGPT | Drafting and structuring decision entries, including decisions 004, 005 and 006. |
| BUILD-LOG.md | ChatGPT | Organizing the weekly build log based on actual project progress and repository history. |
| docs/hardware-standard.md | ChatGPT | Equipment research assistance, documentation and budget calculations. Prices were obtained from Kazakhstan retailer listings. |
| README.md | ChatGPT | Updating project documentation, milestones, links and the budget summary. |
| evidence/m1-ping-win-to-linux.png, evidence/m1-ping-linux-to-win.png | Claude (Anthropic) | Small help: it suggested how to write the firewall rule (New-NetFirewallRule). Temirlan set up the Windows node himself, ran every command, checked the output and took the screenshots. |
| docs/architecture.md, the empty folders docs/, scripts/, runbooks/, evidence/ | Claude (Anthropic) | Help with the structure and the first draft: it explained the task, created the empty folders and drafted the text and the diagram. Nurbolat checked the addresses against his own machines, edited the text and committed it. The ping checks in evidence/ were run by Nurbolat himself. |
| scripts/onboard.sh, scripts/inventory.sh | Claude (Anthropic) | Claude explained the task and wrote the scripts. Nurbolat ran and tested them on both VMs and understands how they work. |
| scripts/onboard.ps1, scripts/inventory.ps1 | Claude (Anthropic) | Claude explained the task and wrote the scripts. Nurbolat tested them across both VMs. Temirlan ran them on his own Windows 11 VM with -LocalOnly, ran onboard.ps1 twice to check that the second run changes nothing, and checked the inventory row. He did not change the code. |
| evidence/m2-windows-scripts-temirlan.png, evidence/m2-windows-scripts-temirlan.txt, Temirlan's Week 2 entry in BUILD-LOG.md | Claude (Anthropic) | Claude hid the temporary password in the screenshot, copied the output into the text file and drafted the log entry. Temirlan ran the commands and took the screenshot. |
| README.md, BUILD-LOG.md, docs/hardware-standard.md, docs/decisions.md | Claude (Anthropic) | Fixed the broken Markdown formatting, restored the Week 1 build log, and updated the status of the combined inventory, Decision 004, runbooks and backups. |
