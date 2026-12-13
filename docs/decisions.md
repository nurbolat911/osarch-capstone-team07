# Decision Log — Team 07



**Project:** Shanyrak Accounting  

**Variant:** 1  

**Author:** Nuraly Kuspek  

**Date:** 2026-12-13



## Decision 001 — Shared File Storage



- **Considered:** Samba, cloud storage, and separate local storage on each workstation.

- **Chose:** Samba on the Debian Linux server, using `/srv/accounting` as the shared folder.

- **Why:** Windows users can access the same files through a network drive. Centralized storage makes access management and backups easier.

- **Cost:** The server must remain available. If the server or network fails, users temporarily lose access to shared files.

- **Status:** Planned.



## Decision 002 — Local Backup Storage



- **Considered:** Cloud backup, backup on the main disk, and backup on a separate disk.

- **Chose:** A second disk on the Linux server, mounted at `/backup`.

- **Why:** The client does not want cloud storage. A separate disk protects backup copies if the main storage disk fails.

- **Cost:** Additional disk capacity is required. A local backup does not protect against theft, fire, or complete server failure.

- **Status:** Planned.



## Conclusion



These decisions support centralized file storage, local data protection, and simple access for Windows users. Implementation and testing will be completed in the next milestones.

