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
