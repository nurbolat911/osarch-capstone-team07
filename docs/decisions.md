# Decision Log — Team 07

**Project:** Shanyrak Accounting
**Variant:** 1
**Author:** Nuraly Kuspek

## Decision 001 — Shared File Storage

- **Considered:** Samba, cloud storage, and separate local storage on each workstation.
- **Chose:** Samba on Ubuntu Server 24.04 LTS, using /srv/accounting as the shared folder.
- **Why:** Windows users can access the same files through a network drive. Centralized storage makes access management and backups easier.
- **Cost:** If the server or network fails, users temporarily lose access to shared files.
- **Status:** Planned.

## Decision 002 — Local Backup Storage

- **Considered:** Cloud backup, backup on the main disk, and backup on a separate disk.
- **Chose:** A second disk on the Linux server, mounted at /backup.
- **Why:** A separate disk protects backup copies if the main storage disk fails. It also allows the company to keep its data locally.
- **Cost:** An additional disk is required. A local backup does not protect against theft, fire, or complete server failure.
- **Status:** Planned.

## Decision 003 — One Linux system for the whole team

- **Considered:** Debian 13, Ubuntu Server 24.04.
- **Chose:** Ubuntu Server 24.04 LTS on the Linux node.
- **Why:** Two of us already have Ubuntu from Lab 1, so only one person had to install it again. All documents and scripts are now written and tested for one system.
- **Cost:** About two hours to install it in a new virtual machine on one laptop, because the first start froze, and to redo the ping evidence.
- **Status:** Done.

## Decision 004 — SSH communication between nodes

- **Considered:** Manual execution on each node and remote execution using SSH.
- **Chose:** SSH for communication between Ubuntu Server and Windows 11.
- **Why:** SSH allows us to run commands remotely and manage both nodes without switching between virtual machines.
- **Cost:** SSH requires additional configuration, authentication and firewall rules.
- **Status:** Done. Tested in both directions on 24 December (evidence/).

## Decision 005 — Group-based access permissions

- **Considered:** Individual permissions and group-based permissions.
- **Chose:** Separate groups for accountants and auditors. Accountants have read and write access, while auditors have read-only access.
- **Why:** Using groups makes it easier to manage employees and prevents auditors from accidentally changing accounting files.
- **Cost:** Group membership and access permissions must be configured and tested correctly.
- **Status:** Planned, pending testing.

## Decision 006 — Weekly external backup

- **Considered:** Internal disk backup only, cloud backup, and external disk backup.
- **Chose:** Make an additional backup copy once a week on an external drive and store it in a different location.
- **Why:** If the server is damaged or stolen, the company can still recover its data from the external backup.
- **Cost:** The company needs an additional external drive. Someone must regularly create and verify the weekly backup.
- **Status:** Planned.

## Conclusion

These decisions help us build a reliable and secure working environment for Shanyrak Accounting. Ubuntu and Windows communicate through the network, employees receive access based on their roles, and important accounting data is protected by local and external backups.