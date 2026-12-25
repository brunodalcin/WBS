# WBS — Warnet Billing System

> **This fork builds and runs in Delphi 13.** See [what broke and how it was migrated](MIGRATION.md).

> A client/server **internet-café (warnet) billing system** for Windows, written in
> **Delphi** around 2001. A central operator console meters time and cost for up to **20
> client PCs** over TCP/IP, locks down each workstation, syncs their clocks, and writes every
> session to a database for reporting. Battle-tested in **20+ warnets across Indonesia** back in
> the dial-up era — now preserved here as open source.

<p align="left">
  <img alt="Platform" src="https://img.shields.io/badge/platform-Windows%209x%2FMe%2FNT%2F2000-0078D6">
  <img alt="Language" src="https://img.shields.io/badge/language-Delphi%20%2F%20Object%20Pascal-E3342F">
  <img alt="Architecture" src="https://img.shields.io/badge/architecture-client%2Fserver%20TCP%2FIP-008080">
  <img alt="Version" src="https://img.shields.io/badge/version-0.5.1a%20(2001)-blueviolet">
  <img alt="License" src="https://img.shields.io/badge/license-MPL--2.0-blue">
</p>

> **Heads-up — historical software.** WBS targets Windows 9x/Me/NT/2000, Delphi 5, and
> MS Access 2000 over a LAN. It's published for **preservation, study, and nostalgia**, not for
> production use on modern networks. See [Security & historical caveats](#security--historical-caveats).

---

## Table of Contents

- [What is a "warnet" and why this exists](#what-is-a-warnet-and-why-this-exists)
- [Features](#features)
- [Architecture](#architecture)
- [The wire protocol](#the-wire-protocol)
- [How billing works](#how-billing-works)
- [Data model](#data-model)
- [Components in this repo](#components-in-this-repo)
- [System requirements (original)](#system-requirements-original)
- [Setup & usage (original)](#setup--usage-original)
- [Building from source](#building-from-source)
- [Licensing / serial system](#licensing--serial-system)
- [Security & historical caveats](#security--historical-caveats)
- [Repository layout](#repository-layout)
- [Credits](#credits)
- [License](#license)

---

## What is a "warnet" and why this exists

A **warnet** (*warung internet*) is an Indonesian internet café — rows of PCs rented out by the
hour. In ~2000–2001, before cheap home broadband, warnets were how many Indonesians got online,
and operators needed a way to **meter each seat and bill customers like a taxi meter**.

**WBS (Warnet Billing System)** is exactly that: an operator sits at a **server console** and
watches every client PC's running time and accumulating cost in real time; each **client PC** runs
a locked-down full-screen agent that the customer logs into and that tracks their session. It also
works for plain **computer-rental** businesses.

Per the original author's notes, WBS ran in **20+ warnets across Indonesia**.

---

## Features

From the original (Indonesian) documentation, verified against the source:

- **Per-hour billing with per-minute granularity and a minimum charge** — "like a taxi meter."
- **Multi-rate tariffs** — different rates per customer group: **Guest, Member, Admin, and VIP
  Member**, each with its own cost and minimum charge.
- **Hardened client** — the workstation is locked down: Start button, **Ctrl-Alt-Del**, Screen
  Properties, and **Alt-Tab** are disabled, and a full-screen cover window (`HIDEME`) sits over
  the desktop so customers can't escape the billing shell.
- **Clock synchronization** — every client's clock is forced to match the server's, so there are
  no disputes about elapsed time.
- **Live operator monitoring** — the server shows each seat's elapsed time and running cost, and
  the operator can **log a client out** remotely from the server.
- **Remote power control** — the operator can **reboot or shut down** any client remotely (with a
  confirmation prompt).
- **Operator & role accounts** — separate **ADMIN** and **OPERATOR** logins on the server.
- **Database-backed reporting** — every transaction is written to an **MS Access 2000** database,
  so reports can be built with Access's report generator.
- **Grace period & free time** — configurable grace period / free-time handling in the tariff
  logic (added in later 0.4.x–0.5.x updates).
- **Broadcast & messaging** — the operator can broadcast a message to all seats; a customer can
  send a "help me" message to the operator.

---

## Architecture

```
                         ┌────────────────────────────────────────┐
                         │          wServer (operator PC)          │
                         │  • TServerSocket (listens for clients)  │
                         │  • Live grid: 20 seats, time + cost     │
                         │  • ADMIN / OPERATOR login               │
                         │  • Tariffs, members, PCs, users         │
                         │  • Writes sessions → MS Access (ODBC)   │
                         └───────────────┬────────────────────────┘
                                         │  TCP/IP  (ScktComp / WinSock)
                                         │  custom text protocol
         ┌───────────────────────────────┼───────────────────────────────┐
         ▼                               ▼                               ▼
┌──────────────────┐          ┌──────────────────┐          ┌──────────────────┐
│ wClient (seat 1) │          │ wClient (seat 2) │   ...    │ wClient (seat N) │
│ • full-screen    │          │ • clock synced   │          │ • lock/reboot/   │
│   lockdown shell │          │   to server      │          │   shutdown on cmd│
│ • shows time/cost│          │ • login by group │          │ • up to 20 seats │
└──────────────────┘          └──────────────────┘          └──────────────────┘
```

- **`wServer`** — the operator console: a `TServerSocket` accepts connections from each seat and
  drives a dashboard of up to **20 client group-boxes**, each showing start time, elapsed time, and
  cost, with per-seat **Message / Reset / Transaction / Disable / Kill** buttons plus global setup.
- **`wClient`** — a Delphi forms app using `TClientSocket`. It connects to the server's IP, renders
  a minimal billing panel, forces itself full-screen, and disables the usual Windows escape hatches.
- **Transport** — Borland `ScktComp` sockets (WinSock) carrying a simple **line/`[DEL]`-delimited
  text protocol** (below).

---

## The wire protocol

Communication is plain text (the token vocabulary is captured in
[`w_data_type.txt`](w_data_type.txt)). A field separator token `[DEL]` and commas delimit
arguments. Key verbs observed in the client & server source:

| Category | Messages | Meaning |
|----------|----------|---------|
| **Handshake** | `SYNC` / `SYNCACK` / `REC` / `ACK` | Connection sync & acknowledgements |
| **Session** | `LOGIN`, `WHO`, `LOGOUT` | Seat login, identity query, logout |
| **Identity** | `STATION[DEL]client01[1]user[2]warnet[3]-` | Workstation / user / café identity |
| **Auth roles** | `AUTHGST`, `AUTHMBR`, `AUTHVIP`, `AUTHSPV`, `AUTHADM` | Authorize as Guest / Member / VIP / Supervisor / Admin |
| **Tariffs** | `QRENTIME`/`RENTIME`, `QRENTAMT`/`RENTAMT`, `QOTRAMT`/`OTRAMT` | Query/return rent time, rent amount, overtime amount |
| **Totals** | `TRENTAMT`, `TOTRAMT` | Total rent / overtime amounts at logout |
| **Display** | `TIME[DEL]`, `DATE[DEL]`, `BACKGROUND[DEL]…bmp` | Clock sync and client wallpaper |
| **Messaging** | `BROADCAST,<text>`, `MESSAGE,<text>` | Operator broadcast / customer→operator message |
| **Control** | `LOCK`, `REBOOT`, `SHUTDOWN`, `KILL` | Lock screen, remote reboot/shutdown, force logout |

> `LOCK` and `KILL` are the most-used control verbs in the server — the operator's levers for
> freezing or ending a seat's session.

---

## How billing works

- Tariffs are keyed by **transaction type** and **member type** (Guest/Member/Admin/VIP), each with
  a **cost rate**, a **minimum cost**, and free/grace handling — see `MinCostOf(TrxType,
  MemberType)` and the `Costs[]` table in the server.
- Time is metered **per minute**, but a **minimum charge** applies (so a 2-minute session still bills
  the minimum) — the "taxi-meter" model from the feature list.
- A configurable **grace period** and **free time** adjust the first minutes of a session (added in
  the 0.4.x–0.5.x updates).
- At logout the server computes rent and overtime totals (`TRENTAMT` / `TOTRAMT`) and the operator
  console shows a **running revenue** figure for the day (`lblRevenue`, pulled from the DB).

---

## Data model

Sessions and configuration live in an **MS Access** database (`WSERVA1.MDB`, reached via an ODBC
DSN named `wServer`). Tables referenced by the server:

| Table | Purpose |
|-------|---------|
| `MS_SETUP` | Global settings (grace period, flags, etc.) |
| `MS_COST` | Tariff/rate table per transaction & member type |
| `MS_MEMBER` | Registered café members |
| `MS_USER` | Operator / admin accounts |
| `MS_COMPUTER` | Client PC list with IP addresses |
| `TX_INTERNET` | Transaction log — one row per billed session |

Because the store is Access, operators could build their own reports with the Access report
generator. The server also writes per-day **log files** under `Server/Log/` (the repo preserves
originals from 2001, named `YYMMDDhhmmss.log`).

---

## Components in this repo

| Component | Folder | What it is |
|-----------|--------|------------|
| **Server** (`wServer`) | `Server/` | The operator console — main dashboard (`MAIN.PAS`) plus maintenance forms for tariffs (`UCOST`/`ucostflds`), members (`UMBR`/`UMBRFLDS`), PCs (`UPC`/`UPCFLDS`), users (`UUSER`/`uuserflds`), password (`UPWD`), registration (`REGIST`), and a quit dialog. Uses `Db`/`DBTables` for Access. |
| **Client** (`wClient`) | `Client/` | The locked-down seat agent (`MAIN.PAS`) + the full-screen cover form (`HIDEME.PAS`). |
| **Serial Generator** (`SSNG`) | `SerialGenerator/` | The author's internal licensing tool — generates/validates serial numbers from a Customer ID, the C: volume serial, and an expiry date. |
| **Database** | `WSERVA1.MDB` | The original MS Access 2000 schema/data. |
| **Protocol notes** | `w_data_type.txt` | The text-protocol vocabulary. |
| **Icon** | `FreeBilly.ico` | Application icon. |

---

## System requirements (original)

**Billing Server**
- Windows 9x / Me / NT / 2000
- ~10 MB free space to install, + ~30 MB/month for transactions and logs
- TCP/IP network

**Billing Client**
- Windows 9x / Me
- ~2 MB free space
- TCP/IP network

---

## Setup & usage (original)

> Reconstructed from the original Indonesian README. The binary installers and download links
> referenced there are no longer available — build from source (below).

**Server**
1. Install the server; in **Control Panel → ODBC**, create a **System DSN** named `wServer`
   pointing at `wserva1.mdb`.
2. Launch `wServer` and log in as **ADMIN** (default password `ADMIN`).
3. Enter the list of **client PCs and their IP addresses**.
4. Add your **OPERATOR** users, then log in as an operator.
5. Enter your **member** list.

**Client**
1. Install the client on each seat; allow it to restart the PC.
2. On first launch, enter the **server's IP address**, plus a default search engine / start page
   for Internet Explorer.
3. The client comes up full-screen and locked down, ready for a customer to log in.

📺 There is no video; the original walkthrough links are defunct.

---

## Building from source

Per the author's note, WBS was built with **Delphi 5 on Windows 2000**. To rebuild:

- **Server:** open `Server/wServer.dpr` in Delphi (5–7). It uses the BDE/`DBTables` + `ScktComp`;
  ensure an ODBC/BDE path to the Access DB is configured.
- **Client:** open `Client/wClient.dpr` in Delphi; it uses `ScktComp`, `Registry`, and `ShellAPI`.
- **Serial generator:** open `SerialGenerator/SSNG20.DPR`.

Each project ships its Delphi `.dpr`/`.dof`/`.cfg`/`.res` files. Modern Delphi or **Lazarus/Free
Pascal** can likely build the apps with adjustments (notably the legacy `ScktComp` sockets and BDE
database access).

> The exact server/client/database build steps are marked **TBD** in the original README; the
> `.dpr` project files are the authoritative entry points.

---

## Licensing / serial system

WBS used a per-customer serial scheme (the `SerialGenerator`/`SSNG` tool). From the source:

- The server generates a **Customer ID**; the operator sent it (plus café name/address/phone) to
  the author, who returned a **Serial Number**.
- A serial encodes **Customer ID + the C: drive volume serial (`GetVolumeInformation`) + an expiry
  date (`YYYYMM`)**, run through a small home-grown transform: a string reversal + character-swap,
  a `+20` Caesar shift, and a **4-character CRC checksum** (`SimpleEncrypt` / `SimpleDecrypt`).
- Validation (`SerialCheck`) decrypts the serial, checks the CRC, and confirms the embedded expiry
  date is still in the future and the embedded Customer ID + volume serial match the machine.

> This is **obfuscation, not real cryptography** — it's documented here for historical interest.
> The project is now open source under the MPL-2.0; the serial gate is a period artifact.

---

## Security & historical caveats

This is **2001-era software** — enjoy it as a time capsule, not a production tool:

- **Obsolete platforms** — Windows 9x/Me/NT/2000, Delphi 5, BDE, and MS Access 2000.
- **Plaintext LAN protocol** — the socket protocol is unencrypted and unauthenticated by modern
  standards; it assumes a trusted café LAN.
- **Default credentials** — the server ships with ADMIN password `ADMIN`.
- **Weak serial obfuscation** — see above; not a security control.
- **Aggressive client lockdown** — the client disables Ctrl-Alt-Del/Alt-Tab and covers the desktop;
  only run it on machines you own and intend to kiosk.

Don't expose any of this to the public internet. Use it to study turn-of-the-millennium Delphi
client/server design, or to get a WinNT/9x VM billing a few DOSBox-era "seats" for fun.

---

## Repository layout

```
WBS/
├── Server/                 # wServer — operator console (Delphi)
│   ├── MAIN.PAS            # main dashboard: sockets, 20 seats, billing, DB
│   ├── UCOST/UCOSTFLDS…    # tariff maintenance forms
│   ├── UMBR/UMBRFLDS…      # member maintenance
│   ├── UPC/UPCFLDS…        # client-PC maintenance
│   ├── UUSER/UUSERFLDS…    # operator/user maintenance
│   ├── UPWD, REGIST, QUITDLG  # password, registration, quit dialog
│   ├── wServer.dpr/.dof/.cfg/.res
│   └── Log/                # original 2001 session logs (YYMMDDhhmmss.log)
├── Client/                 # wClient — locked-down seat agent
│   ├── MAIN.PAS            # socket client, billing panel, lockdown
│   ├── HIDEME.PAS/.DFM     # full-screen desktop cover form
│   └── wClient.dpr/.dof/.cfg/.res
├── SerialGenerator/        # SSNG — serial-number generator/validator
│   └── SSNG1.PAS, SSNG20.DPR/.DOF/.CFG
├── WSERVA1.MDB             # MS Access 2000 database
├── w_data_type.txt         # wire-protocol vocabulary
├── FreeBilly.ico           # app icon
├── README.md
└── LICENSE                 # Mozilla Public License 2.0
```

---

## Credits

- **Author:** Arief Wahyu Nugraha (`AWN`), 2000–2001.
- **Original audience:** Indonesian warnet / computer-rental operators; deployed in 20+ warnets.
- **Part of** a family of the author's retro tools (see also his DOS and database utilities).

---

## License

Released under the **Mozilla Public License 2.0** — see [`LICENSE`](LICENSE). The original README
also carried an explicit **"provided as-is, no warranty"** disclaimer (memorably phrased: if a bug
makes your computer explode and your house burns down, that's not the author's responsibility 🙂).

---

<sub>WBS — the taxi meter for a room full of PCs. A preserved slice of Indonesia's dial-up warnet era.</sub>
