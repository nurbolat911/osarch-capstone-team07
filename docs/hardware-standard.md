\# Hardware Standard — Team 07



Project: Shanyrak Accounting

Variant: 1

Prepared by: Nuraly Kuspek

Price research date: 25 December 2026

Currency: KZT



\## 1. Company requirements



Shanyrak Accounting has 12 employees:



\- 8 accountants

\- 2 auditors

\- 1 office manager

\- 1 partner



The company needs reliable computers for office work, accounting software, spreadsheets and access to shared files. A central Linux server is required for file storage and backups.



\## 2. Workstations



\### Accountants — 8 computers



Model: WW-KZ Office PC, SKU 187681

Processor: Intel Core i3-12100, 4 cores

RAM: 16 GB DDR4

Storage: 512 GB SSD

Graphics: Intel UHD Graphics 730

Operating system: Windows 11 Pro, purchased separately

Keyboard and mouse: Included



Quantity: 8

Unit price: 272,890 KZT

Total: 2,183,120 KZT

Store: White Wind, Kazakhstan

Date checked: 25 December 2026

Source: https://shop.kz/offer/kompyuter-ofisnyy-ww-kz-intel-core-i3-12100-512-gb-ssd-16-gb/



Reason: This computer is suitable for accounting applications, spreadsheets, documents and everyday office tasks. A dedicated graphics card is not necessary.



\### Auditors — 2 computers



Model: WW-KZ Office PC, SKU 186762

Processor: Intel Core i5-14400, 10 cores

RAM: 16 GB DDR5

Storage: 512 GB SSD

Graphics: Intel UHD Graphics 730

Operating system: Windows 11 Pro, purchased separately

Keyboard and mouse: Included



Quantity: 2

Unit price: 375,590 KZT

Total: 751,180 KZT

Store: White Wind, Kazakhstan

Date checked: 25 December 2026

Source: https://shop.kz/offer/kompyuter-ofisnyy-ww-kz-intel-core-i5-14400-512-gb-ssd-16-gb-ddr-5/



Reason: Auditors may work with large spreadsheets, financial reports and several applications at the same time. The Core i5 provides additional processing power.



\### Office Manager — 1 computer



Model: WW-KZ Office PC, SKU 187681

Processor: Intel Core i3-12100

RAM: 16 GB DDR4

Storage: 512 GB SSD

Graphics: Intel UHD Graphics 730

Operating system: Windows 11 Pro, purchased separately

Keyboard and mouse: Included



Quantity: 1

Unit price: 272,890 KZT

Total: 272,890 KZT

Store: White Wind, Kazakhstan

Date checked: 25 December 2026

Source: https://shop.kz/offer/kompyuter-ofisnyy-ww-kz-intel-core-i3-12100-512-gb-ssd-16-gb/



Reason: The office manager mainly uses email, documents, spreadsheets and web applications. The same standard as the accountants reduces maintenance costs.



\### Partner — 1 computer



Model: WW-KZ Office PC, SKU 186762

Processor: Intel Core i5-14400

RAM: 16 GB DDR5

Storage: 512 GB SSD

Graphics: Intel UHD Graphics 730

Operating system: Windows 11 Pro, purchased separately

Keyboard and mouse: Included



Quantity: 1

Unit price: 375,590 KZT

Total: 375,590 KZT

Store: White Wind, Kazakhstan

Date checked: 25 December 2026

Source: https://shop.kz/offer/kompyuter-ofisnyy-ww-kz-intel-core-i5-14400-512-gb-ssd-16-gb-ddr-5/



Reason: The partner needs a computer for reviewing reports, online meetings and working with several applications at the same time.



\## 3. Linux File Server



Model: Lenovo ThinkSystem ST50 V2 7D8J 2409/002

Product code: 7D8JA045EA

Processor: Intel Xeon E-2324G, 4 cores, 3.1 GHz

RAM: 16 GB DDR4 ECC

Storage: 2 x 1 TB SATA HDD

Network: 1 Gigabit Ethernet

Operating system: Ubuntu Server 24.04 LTS

Form factor: Tower



Quantity: 1

Unit price: 581,645 KZT

Total: 581,645 KZT

Store: IT DOS, Almaty, Kazakhstan

Date checked: 25 December 2026

Source: https://itdoss.kz/p121893819-server-lenovo-st50.html



Reason: This is a dedicated server designed for small businesses. ECC memory helps detect and correct certain memory errors. The server will provide centralized storage through Samba and run scheduled backups.



The server will store shared files in /srv/accounting. One included 1 TB disk will be used as primary storage. The other will be retained as a spare after installing the larger backup disk.



Ubuntu compatibility and disk mounting hardware must be confirmed with the supplier before purchase.



\## 4. Internal Backup Drive



Model: Seagate IronWolf ST6000VN006

Capacity: 6 TB

Interface: SATA III

Form factor: 3.5 inch

Speed: 5400 RPM

Cache: 256 MB



Quantity: 1

Unit price: 174,990 KZT

Total: 174,990 KZT

Store: White Wind, Kazakhstan

Date checked: 25 December 2026

Source: https://shop.kz/offer/zhestkiy-disk-hdd-6-tb-seagate-ironwolf-nas-st6000vn006-3-5-256-mb-sata-iii/



Reason: This drive provides separate backup storage with enough space for several versions of accounting files. It will replace the second included 1 TB disk and will be mounted at /backup.



Nightly backups will be created automatically using a Bash script and a systemd timer.



\## 5. External Backup Drive



Model: Apacer AC533

Capacity: 4 TB

Interface: USB 3.2 Gen 1

Form factor: 2.5 inch



Quantity: 1

Unit price: 105,290 KZT

Total: 105,290 KZT

Store: White Wind, Kazakhstan

Date checked: 25 December 2026

Source: https://shop.kz/offer/vneshniy-zhestkiy-disk-4-tb-2-5-apacer-ac533-black/



Reason: The company needs an additional backup outside the server. Once a week, the latest accounting backup will be copied to this encrypted external drive.



The drive will be disconnected after verification and stored in a separate location. It does not need to contain the entire history stored on the internal backup disk.



\## 6. Monitors



Model: Sanc M2453FXG

Screen size: 23.8 inches

Resolution: 1920 x 1080 Full HD

Panel: IPS

Connection: HDMI or VGA



Quantity: 12

Unit price: 41,300 KZT

Total: 495,600 KZT

Store: White Wind, Kazakhstan

Date checked: 25 December 2026

Source: https://shop.kz/offer/monitor-23-8-sanc-m2453fxg-black/



Reason: Full HD monitors provide enough space for documents, spreadsheets and everyday office work.



\## 7. Operating System Licenses



Product: Microsoft Windows 11 Professional

Product code: HAV-00160

Architecture: 64-bit

License package: BOX, USB



Quantity: 12

Unit price: 120,900 KZT

Total: 1,450,800 KZT

Store: White Wind, Kazakhstan

Date checked: 25 December 2026

Source: https://shop.kz/offer/microsoft-windows-11-professional-64-bit-usb/



Reason: Windows 11 Pro supports business features such as BitLocker encryption and access management. Each workstation requires its own valid license.



Ubuntu Server 24.04 LTS does not require a paid operating system license.



\## 8. Total Budget



| Equipment | Quantity | Unit Price (KZT) | Total (KZT) |

|---|---:|---:|---:|

| Accountant computers | 8 | 272,890 | 2,183,120 |

| Auditor computers | 2 | 375,590 | 751,180 |

| Office manager computer | 1 | 272,890 | 272,890 |

| Partner computer | 1 | 375,590 | 375,590 |

| Lenovo file server | 1 | 581,645 | 581,645 |

| Internal backup HDD | 1 | 174,990 | 174,990 |

| External backup HDD | 1 | 105,290 | 105,290 |

| Monitors | 12 | 41,300 | 495,600 |

| Windows 11 Pro licenses | 12 | 120,900 | 1,450,800 |

| Ubuntu Server | 1 | 0 | 0 |

| Total | | | 6,391,105 |



Hardware subtotal: 4,940,305 KZT

Windows licenses: 1,450,800 KZT

Final total: 6,391,105 KZT



\## 9. Justification



We selected two workstation standards to balance performance and cost. Accountants and the office manager receive Core i3 computers, while auditors and the partner receive Core i5 computers.



All workstations have 16 GB of RAM and SSD storage. Using similar computers makes maintenance easier.



The Lenovo server provides centralized file storage. A separate internal disk is used for daily backups, and an external drive provides a weekly backup stored in another location.



\## 10. Assumptions and limitations



\- Prices were researched from Kazakhstan retailer listings on 25 December 2026.

\- Prices and stock availability may change.

\- The company is assumed to have existing network equipment.

\- The budget assumes a document-based workload that fits within the primary 1 TB disk.

\- Delivery, installation, UPS equipment, accounting software and office application licenses are not included.

\- Hardware compatibility and available quantities must be confirmed before ordering.



\## 11. Conclusion



The proposed hardware standard provides 12 workstations, a central file server, daily local backups and weekly external backups.



The total estimated budget is 6,391,105 KZT.

