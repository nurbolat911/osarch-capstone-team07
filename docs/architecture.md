\# Architecture



Client: Shanyrak Accounting, 12 people (8 accountants, 2 auditors, 1 office manager, 1 partner).



\## The problem

The 1C database is on one accountant's desktop. If that desktop breaks, the whole year of data is lost. Backups are made only when somebody remembers. The client wants every desk to reach the database, a daily backup, and no cloud anywhere.



\## Machines

| Node | System | Address | What it does |

|------|--------|---------|--------------|

| Linux node | Debian 13 | 10.0.2.3 | file server with a Samba share /srv/accounting, and a second disk /backup |

| Windows node | Windows 11 | 10.0.2.4 | accountant desk, opens the share \\\\10.0.2.3\\accounting |



\## Network

Both nodes are virtual machines in VirtualBox 7.1 on one laptop. They are in one NAT Network, 10.0.2.0/24. They can reach each other and the internet, and nothing outside the laptop can reach them. For SSH from the laptop to Debian we use a port forward, 127.0.0.1:2222 to 10.0.2.3:22.



```mermaid

flowchart LR

\&#x20; subgraph Host\\\[Laptop with VirtualBox 7.1]

\&#x20;   subgraph NAT\\\[NAT Network 10.0.2.0/24]

\&#x20;     subgraph L\\\[Linux node 10.0.2.3]

\&#x20;       S\\\[Samba share /srv/accounting]

\&#x20;       B\\\[(Second disk /backup)]

\&#x20;     end

\&#x20;     W\\\[Windows node 10.0.2.4]

\&#x20;   end

\&#x20; end

\&#x20; W -- "opens the share" --> S

\&#x20; S -- "nightly backup" --> B

```



\## Why we built it this way

We put the database in one shared folder on the Linux node, so every desk opens the same data and there is only one place to back up. The Windows desk opens that folder like a normal network drive. The backup goes to a second disk in the same network, because the client does not want the cloud. Both nodes are in one network so they can reach each other and download packages.



\## Check

The two nodes reach each other. The results are in evidence/ping-linux-to-windows.txt and evidence/ping-windows-to-linux.txt. Both show 4 packets sent and 4 received, 0% loss.



\## What is not done yet

The Samba share, the second disk, the backup job, and the onboarding and inventory scripts. These come in the next milestones.

