# osarch-capstone-team07

Team: Team 07
Members: Adilkhan Nurbolat, Bostan Temirlan, Kuspek Nuraly
Variant: 1, Shanyrak Accounting

Shanyrak Accounting is an office of 12 people: 8 accountants, 2 auditors, 1 office manager and 1 partner. Their 1C database is on one accountant's desktop and backups are made only when somebody remembers. We build a small office network with a Linux file server and a Windows workstation, and a nightly backup to a second disk. Nothing goes to the cloud, because the client asked for that.

## Who does what

- Nurbolat: the repository, the Linux node, the shared folder, the backup disk and the backup job.
- Temirlan: the Windows node, the network drive, and the onboarding and inventory scripts for Windows.
- Nuraly: the hardware standard, the runbooks, the decision log and the build log.

## Where things are

- docs/architecture.md: the machines and the network.
- docs/decisions.md: our choices and why.
- evidence/: ping between the two nodes.
- BUILD-LOG.md: who did what each week.

## AI Usage

| File | Tool | Purpose |
|---|---|---|
| docs/decisions.md | ChatGPT | Drafting and structuring decision entries |
| BUILD-LOG.md | ChatGPT | Organizing the weekly build log |
| evidence/m1-ping-win-to-linux.png, evidence/m1-ping-linux-to-win.png | Claude (Anthropic) | Small help: it suggested how to write the firewall rule (New-NetFirewallRule). Temirlan set up the Windows node himself, ran every command, checked the output and took the screenshots. |
| docs/architecture.md, the empty folders docs/, scripts/, runbooks/, evidence/ | Claude (Anthropic) | Help with the structure and the first draft: it explained the task, created the empty folders and drafted the text and the diagram. Nurbolat checked the addresses against his own machines, edited the text and committed it. The ping checks in evidence/ were run by Nurbolat himself. |
| scripts/onboard.sh, scripts/inventory.sh | Claude (Anthropic) | Claude explained the task and wrote the scripts. Nurbolat ran and tested them on both VMs and understands how they work. |
| scripts/onboard.ps1, scripts/inventory.ps1 | Claude (Anthropic) | Claude explained the task and wrote the scripts. Nurbolat tested them across both VMs. |
