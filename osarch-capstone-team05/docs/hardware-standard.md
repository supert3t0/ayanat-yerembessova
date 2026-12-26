<img width="1101" height="636" alt="image" src="https://github.com/user-attachments/assets/c7e08ff9-c2de-4daa-b8fd-288466a36200" /># Hardware standard - Tenge Flow

Three user roles plus the central log collector server and UPS. One model per role, so spare parts, drivers, OS images, and onboarding scripts are the same for everyone in that role.

> Note: Every price below is from a real listing checked on the stated date at a Kazakhstani vendor (links/screenshots archived in `evidence/`).

## Standard

| Role | Qty | Model |  | processor, RAM, ROM, OS | Vendor | Date checked |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Developers | 6 | [WW-KZ Office Computer](https://shop.kz/offer/kompyuter-ofisnyy-ww-kz-intel-core-i5-14400-512-gb-ssd-16-gb-ddr-5/) | Intel Core i5 14400, 512 GB SSD, 16 GB DDR-5, Linux | 375 590 KZT | shop.kz | 2026-12-26|
| Analysts | 3 | [Laptop Ninkear A15 Pro](https://shop.kz/offer/noutbuk-ninkear-a15-pro-nklpa15proyf5516512/) | AMD Ryzen 5, 16 GB RAM, 512 GB SSD, Windows 11 Home | 315 990 KZT | shop.kz | 2026-12-26 |
| Support | 2 | [Computer Dell OptiPlex Tower 7020 XCTO](https://shop.kz/offer/kompyuter-dell-optiplex-tower-7020-xcto-210-bldk-2/) | Intel Core i3, 8 GB RAM, 256 GB SSD, Windows 11 Pro | 439 990 KZT | shop.kz | 2026-12-26 |
| Compliance | 2 | [Computer HP OmniDesk Desktop M02-0016ci](https://shop.kz/offer/kompyuter-hp-omnidesk-desktop-m02-0016ci-e1xt1ea/) | Intel Core i5, 16 GB RAM, 512 GB SSD, Windows 11 Pro | 539 990 KZT | shop.kz | 2026-12-26 |
| Management | 2 | [Computer HP OmniDesk Desktop M02-0016ci](https://shop.kz/offer/kompyuter-hp-omnidesk-desktop-m02-0016ci-e1xt1ea/) | Intel Core i5, 16 GB RAM, 512 GB SSD, Windows 11 Pro | 539 990 KZT | shop.kz | 2026-12-26 |

| Log & Inventory Server | 1 | DEXP MINI ENTRY Mini PC | Intel N100, 8 GB DDR4, 256 GB NVMe SSD, Ubuntu Server 24.04 LTS | 176 890 | shop.kz | 2026-12-26 |
| UPS for server | 1 | APC Back-UPS 650VA (`BV650I-GR`) | 375 W, surge protection, keeps collector online during outages | 45 990 | shop.kz | 2026-12-26 |

**Total: 6 849 274 KZT** (`6 x 544 414 + 3 x 499 990 + 6 x 309 990 + 176 890 + 45 990`). The Windows 11 Home -> Pro upgrades (needed for BitLocker and Local Security Policy auditing) are an extra license cost.

## Why, per role

* **Developers.** Local Docker containers, payment microservices, and test databases need 32 GB RAM and a 1 TB SSD. Purchased without pre-installed Windows (`No OS`) to avoid wasted license fees, because all 6 developer laptops run Ubuntu 24.04 LTS with LUKS disk encryption.
* **Analysts.** Large SQL exports, financial models, and BI dashboards need 16 GB RAM and a 512 GB SSD to avoid disk swapping. Windows 11 Pro provides native corporate BI compatibility, BitLocker encryption, and centralized login auditing.
* **Support, Compliance & Management.** Ticketing systems, CRM, regulatory audit logs, and office apps run smoothly on a mid-range Core i5 with 8 GB RAM and a 256 GB SSD. All 6 share one exact SKU: one driver pack, one onboarding script, and Windows 11 Pro for BitLocker and audit event logging (`4624`/`4625`).
* **Log & Inventory Server.** Collecting SSH/Windows authentication logs and running a weekly CSV inventory script is network- and disk-bound, not CPU-bound. A silent, low-power Intel N100 mini PC running Ubuntu Server 24.04 LTS stays on 24/7 in the server closet with minimal electricity cost, while the UPS prevents log corruption during Almaty power dips.

