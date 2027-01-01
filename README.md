# ElNino

A PS5 WebKit jailbreak chain for firmware **14.42**, **14.40**, **14.23**, **14.22**, **14.20**, **14.10** and **14.00**, by **BreadJS**, **Ascend** & **GK1899**.

Open the page in the PS5 browser and the chain runs automatically — all output
shows live in the on-screen **Logs** panel. It runs on any plain static/HTTPS
host (network telemetry is off by default); just make sure `elfldr.elf` is
served at the site root.

## How to use

You need a computer on the same network as the PS5, with Node.js and OpenSSL
installed. It answers the PS5's DNS lookups and serves this page, so you do not
have to trust anyone else's DNS server.

1. On the computer, run this from the repository, with the computer's LAN address
   and the DNS server lookups should be forwarded to (your router, or a public
   resolver such as `1.1.1.1`):

   ```bash
   ./start.sh --ip 192.168.1.50 --upstream 1.1.1.1
   ```

   The first run generates a TLS certificate in `certs/`. It contains a private
   key that is yours alone: do not share or commit it. `sudo` is needed only to
   open ports 53 and 443.
2. On your PS5, go to **Settings → Network → Set Up Internet Connection**, edit
   your connection, and set the **Primary DNS** to the computer's LAN address.
   Leave the **Secondary DNS** empty.
3. Open the **User's Guide** from Settings. It opens this page, and the chain
   starts on its own — watch the Logs panel.
4. When you are done, set the PS5's DNS back to automatic. While it points at the
   computer, other PlayStation addresses are blocked, so PSN does not work.

## Security notes

- After the jailbreak, the payload loader (port 9021) and Payload Manager (port
  8084) listen on the whole network with no known login. Keep the console on a
  network without devices you do not trust, and restart it to close the loader.
- Earlier versions of this repository shipped a TLS private key in
  `certs/localhost.pem`. It is public: if you ever installed that certificate as
  trusted, remove it.
- `SHA256SUMS` records the bundled binaries, and the local host refuses to start if
  they differ. This detects changed files; it does not show what they were built
  from.

## Supported firmware

| Firmware | Status |
| :------: | :----- |
| 14.42    | 🟢 Supported |
| 14.40    | 🟢 Supported |
| 14.23    | 🟢 Supported |
| 14.22    | 🟢 Supported |
| 14.20    | 🟢 Supported |
| 14.10    | 🟢 Supported |
| 14.00    | 🟢 Supported |

## Credits

- **BreadJS**, **Ascend** & **GK1899** — authors
- **SSN (Jaden Miller)** — gave us userland R/W
- **TFujiwara** — gave NaN subscription for GLM 5.3
- **discodrew** — for using Claude subscription
- **UnknownLabs community** — thanks for the ride and the fun calls

## PR Credits

- **n13ldo** — small fixes for 14.00 support
- **siddhi ^^** — 14.40 and 14.42 support
