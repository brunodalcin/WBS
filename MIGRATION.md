# From Delphi 5 to Delphi 13

WBS ran internet cafés in Indonesia in 2001. This branch builds and runs in Delphi 13. The code of 2001 is untouched on
[`master`](https://github.com/brunodalcin/WBS/tree/master), and the original project is [syuaip/WBS](https://github.com/syuaip/WBS).

![The server after a session of one minute](docs/images/server.png)

## Does it still work as in 2001?

| | Same result as the code of 2001 |
|---|---|
| Old routines, only recompiled in Delphi 13 | 377 of 524 |
| Migrated routines, Win32 and Win64 | **524 of 524** |

These are the routines that scramble the network messages and the serial numbers. The database holds a serial number from
2001, and the migrated code still reads it.

We also ran the real programs through a whole session: the operator logs in and adds the member JOSÉ, he logs in at the
client, gets a message with accents, is billed for a minute and leaves. The session is stored correctly in the database.
This worked with the client in Win32 and in Win64.

Also tried in the real programs, on a clean copy of this branch:

- Two clients at once, a member and a guest, each with the right price. One was closed from the server, and both sessions were stored.
- Add, edit and delete in the screens of users, computers, prices and members. Each touches only its own record.
- Wrong passwords, a disabled operator, and SQL typed as a password: all refused.
- The generator makes a serial number that its own test accepts, and refuses it when one letter changes.

## What broke, and what we did

| Problem | Correction |
|---|---|
| **Scrambled text.** A letter now has two bytes. Accents and line breaks turned into `?` on the network, and so did the letters `l` to `z` in serial numbers | The arithmetic is done on bytes again, in [one unit](Shared/wcrypt.pas) instead of three copies |
| **Database.** The BDE is gone from Delphi, and an ODBC source had to be created by hand | FireDAC opens the same `WSERVA1.MDB` directly |
| **Empty fields.** The BDE stored an empty text as NULL. FireDAC stores `''`, which Access can refuse | One option in [`wdatabase.pas`](Server/wdatabase.pas) |
| **Sizes.** Two Windows calls got the size of a buffer in bytes, where they want letters | `Length` instead of `SizeOf` |
| **Four screens were never published**, so no Delphi could build WBS | Rebuilt from the declarations in the code. The layout, the port (1024) and the timers are ours |

### Old errors that we corrected

- Dates were written into the SQL text. On a Windows with the day first, May 12 became December 5.
- SQL typed as a password opened the server, and an apostrophe in a name broke the billing.
- A client with an unknown address wrote over the table of prices.

### Old errors that are still there

- Messages sent quickly one after the other arrive glued together, and all but the first are lost. The light of the bill can turn off
  because of this. A correction changes the protocol, and old clients would not understand it.
- The grace period never works: the server sends `-200` instead of `200`.
- A computer number above 20 writes outside the table.
- Passwords are plain text in the database, and there are fixed ones in the code (`PQRS` / `10240`).

**Do not use it in a real business.**

## Try it

You need Delphi 13; the Community Edition should do. Open `WBS.groupproj`, build all, and run:

```
bin\Win32\wServer.exe /demo
bin\Win32\wClient.exe /demo
```

Log in to the server with `OPR1` / `OPR1`, and to the client with `MEMBER` / `MEMBER`.

**Never start the client without `/demo` on your own PC.** It hides the taskbar, changes Windows policies in the registry, sets
the clock, and obeys the server when it says shut down. With `/demo`, it does none of this. The server then skips the serial number.

Other options: `/db:FILE.mdb` for the server and `/server:ADDRESS` for the client.

## Repeat the checks

```
bin\Win32\WireTest.exe tests\expected.txt
bin\Win32\DbTest.exe WSERVA1.MDB
```

`expected.txt` comes from the [original routines](tests/original.inc), compiled with Free Pascal, which also has one byte per letter.
`DbTest` works on a copy of the database.

## Limits

- We had no Delphi 5, so the old programs were never run. The comparison covers only the routines above.
- The server builds for Win64 but was tested only in Win32: Windows has no 64-bit driver for `.mdb` files.
- Not tried: two PCs (both clients ran on one), and anything that `/demo` turns off, such as the real lock of the client and the check
  of the serial number when the server starts.
- Claude Code wrote the migration and also the checks, which is weaker than checks from someone else.
- [delphi-migration-helper](https://github.com/brunodalcin/delphi-migration-helper) found the risky lines and built the first versions in
  Delphi. It missed one line, the scrambling in `Encrypt`. It does not migrate the BDE: that part was done apart from it.

![The client during a session](docs/images/client.png)
