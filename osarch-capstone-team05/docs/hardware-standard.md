# Hardware standard - Tenge Flow

## Standard

| Role | Qty | PC or Laptop | processor, RAM, ROM, OS(important components) | Additional accessories |price | Vendor | Date checked |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Developers | 6 | [WW-KZ Office Computer](https://shop.kz/offer/kompyuter-ofisnyy-ww-kz-intel-core-i5-14400-512-gb-ssd-16-gb-ddr-5/) | Intel Core i5 14400, 512 GB SSD, 16 GB DDR-5, Linux | [Monitor 27" Philips](https://shop.kz/offer/monitor-27-philips-27e1n1300ae-01-black/) | 375 590 KZT + 78 590 KZT | shop.kz | 2026-12-26|
| Analysts | 3 | [Laptop Ninkear A15 Pro](https://shop.kz/offer/noutbuk-ninkear-a15-pro-nklpa15proyf5516512/) | AMD Ryzen 5, 16 GB RAM, 512 GB SSD, Windows 11 Home | does not need | 315 990 KZT | shop.kz | 2026-12-26 |
| Support | 2 | [Computer Dell OptiPlex Tower 7020 XCTO](https://shop.kz/offer/kompyuter-dell-optiplex-tower-7020-xcto-210-bldk-2/) | Intel Core i3, 8 GB RAM, 256 GB SSD, Windows 11 Pro | [Monitor 23.8" AOC 24P1](https://shop.kz/offer/monitor-23-8-aoc-24p1-black/) | 439 990 KZT + 66 750 KZT | shop.kz | 2026-12-26 |
| Compliance | 2 | [Computer HP OmniDesk Desktop M02-0016ci](https://shop.kz/offer/kompyuter-hp-omnidesk-desktop-m02-0016ci-e1xt1ea/) | Intel Core i5, 16 GB RAM, 512 GB SSD, Windows 11 Pro | [Keyboard Defender Line C-511](https://shop.kz/offer/klaviatura-defender-line-c-511-usb-mysh/) + [Monitor 23.8" AOC 24P1](https://shop.kz/offer/monitor-23-8-aoc-24p1-black/) | 539 990 KZT + 3 490 KZT + 66 750 KZT | shop.kz | 2026-12-26 |
| Management | 2 | [Computer HP OmniDesk Desktop M02-0016ci](https://shop.kz/offer/kompyuter-hp-omnidesk-desktop-m02-0016ci-e1xt1ea/) | Intel Core i5, 16 GB RAM, 512 GB SSD, Windows 11 Pro | [Keyboard Defender Line C-511](https://shop.kz/offer/klaviatura-defender-line-c-511-usb-mysh/) + [Monitor 23.8" AOC 24P1](https://shop.kz/offer/monitor-23-8-aoc-24p1-black/) | 539 990 KZT + 3 490 KZT + 66 750 KZT | shop.kz | 2026-12-26 |

**Total: 7 131 450 KZT** 

## Why, per role

* **Developers.** Local Docker containers, payment microservices, and test databases benefit from a 10-core Intel Core i5-14400, 16 GB DDR5 RAM, and a 512 GB SSD. Choosing pre-built office desktops (`WW-KZ`) without a pre-installed Windows license avoids unnecessary OS fees, as all 6 developer workstations run Linux (Ubuntu 24.04 LTS) with LUKS disk encryption.
* **Analysts.** Large SQL exports, financial models, and BI dashboards require 16 GB RAM and a 512 GB SSD to prevent disk swapping. The Ninkear A15 Pro laptop provides a cost-effective Ryzen 5 platform with portable form factor and Windows 11 Home for corporate Excel and BI tools (note: upgrading to Windows 11 Pro is recommended if BitLocker and local audit policies are required).
* **Support.** Ticketing systems, CRM, messaging, and browser-based customer tools run reliably on an Intel Core i3 with 8 GB RAM and a 256 GB SSD. The Dell OptiPlex Tower provides enterprise-grade durability for daily 8-hour shifts and comes with Windows 11 Pro pre-installed for centralized security management and login auditing (`4624` / `4625`).
* **Compliance & Management.** Both roles share the exact same desktop SKU (`HP OmniDesk Desktop M02-0016ci` with Intel Core i5, 16 GB RAM, and 512 GB SSD) to simplify spare parts, drivers, and onboarding scripts. Compliance needs 16 GB RAM and 512 GB storage to inspect large audit log exports and regulatory archives, while Management requires smooth multitasking for reporting and video calls; pre-installed Windows 11 Pro enables BitLocker encryption and local security policy enforcement across all 4 machines.

