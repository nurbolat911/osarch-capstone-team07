# Decision Log — Team 07



**Project:** Shanyrak Accounting  

**Variant:** 1  

**Author:** Nuraly Kuspek  

**Date:** 2026-12-13



## Decision 001 — Shared File Storage



- **Considered:** Samba, cloud storage, and separate local storage on each workstation.

- **Chose:** Samba on the Ubuntu Linux server, using `/srv/accounting` as the shared folder.

- **Why:** Windows users can access the same files through a network drive. Centralized storage makes access management and backups easier.

- **Cost:** The server must remain available. If the server or network fails, users temporarily lose access to shared files.

- **Status:** Planned.



## Decision 002 — Local Backup Storage



- **Considered:** Cloud backup, backup on the main disk, and backup on a separate disk.

- **Chose:** A second disk on the Linux server, mounted at `/backup`.

- **Why:** The client does not want cloud storage. A separate disk protects backup copies if the main storage disk fails.

- **Cost:** Additional disk capacity is required. A local backup does not protect against theft, fire, or complete server failure.

- **Status:** Planned.



## Decision 003 — One Linux system for the whole team

- **Considered:** Debian 13, Ubuntu Server 24.04.

- **Chose:** Ubuntu Server 24.04 LTS on the Linux node.

- **Why:** two of us already have Ubuntu from Lab 1, so only one person had to install it again. All documents and scripts are now written and tested for one system.

- **Cost:** about two hours to install it in a new virtual machine on one laptop, because the first start froze, and to redo the ping evidence.

- **Status:** Done.


## Conclusion



These decisions support centralized file storage, local data protection, and simple access for Windows users. Implementation and testing will be completed in the next milestones.

