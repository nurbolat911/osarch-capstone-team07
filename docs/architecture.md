# Architecture

Our client is Shanyrak Accounting, an office of 12 people: 8 accountants, 2 auditors, 1 office manager and 1 partner.

## The problem
Right now the 1C database is on one accountant's desktop. If that computer breaks, the data for the whole year is gone. Backups happen only when somebody remembers. The client wants everybody to reach the database from their desk, a daily backup, and no cloud at all.

## Machines
| Node | System | Address | What it does |
|------|--------|---------|--------------|
| Linux node | Ubuntu Server 24.04 | 10.0.2.5 | file server with a Samba share /srv/accounting and a second disk /backup |
| Windows node | Windows 11 | 10.0.2.4 | accountant desk, opens the share \\10.0.2.5\accounting |

## Network
Both nodes are virtual machines in VirtualBox 7.1 on one laptop. They are in one NAT Network, 10.0.2.0/24, so they can reach each other and the internet, but nothing outside the laptop can reach them. To connect to Ubuntu from the laptop with SSH we use a port forward from 127.0.0.1:2223 to 10.0.2.5:22.

```mermaid
flowchart LR
  subgraph Host[Laptop with VirtualBox 7.1]
    subgraph NAT[NAT Network 10.0.2.0/24]
      subgraph L[Linux node 10.0.2.5]
        S[Samba share /srv/accounting]
        B[(Second disk /backup)]
      end
      W[Windows node 10.0.2.4]
    end
  end
  W -- "opens the share" --> S
  S -- "nightly backup" --> B
```

## Why we built it this way
The database goes into one shared folder on the Linux node, so every desk opens the same data and we only have one place to back up. A Windows desk opens that folder like a normal network drive. The backup goes to a second disk because the client does not want the cloud. We put both nodes in one network so they can talk to each other and download packages.

## Check
The two nodes reach each other. The results are in evidence/ping-linux-to-windows.txt and evidence/ping-windows-to-linux.txt. In both files 4 packets were sent and 4 came back, with 0% loss.

## Not done yet
The Samba share, the second disk, the backup job, and the onboarding and inventory scripts. We will do them in the next milestones.

