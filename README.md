<h1 align="center">Insert Coin: 3DS Edition</h1>

<p align="center">
  <b>The Cardputer Zero wallet on the Nintendo 3DS, with the camera and 3D.</b><br>
  The Switch edition's code, on the 3DS's two screens. Homebrew: a .3dsx for the Homebrew Launcher, or a .cia for the HOME Menu.
</p>

> [!WARNING]
> **v0.7.11: every phase of the Switch edition, plus the camera, 3D and a
> vault tied to the console.** Run on a real old 3DS: the camera, layout and
> keyboard are confirmed there. Not yet confirmed on the console: the faster
> drawing, the two-core unlock and the network after the stack fix. Use signet or testnet.

## Screenshots

From the PC simulator (`tools/screenshots.py` in the core), a signet test wallet: the top screen over the bottom one, as on the console. On a real 3DS the top screen is in 3D; the last picture shows it for red-cyan glasses.

<table>
<tr><td align="center"><img src="docs/screenshots/1-title.png" width="230" alt="Title"><br><sub>Title</sub></td><td align="center"><img src="docs/screenshots/2-pin.png" width="230" alt="Unlock: the PIN"><br><sub>Unlock: the PIN</sub></td><td align="center"><img src="docs/screenshots/3-home.png" width="230" alt="Home, synced"><br><sub>Home, synced</sub></td></tr>
<tr><td align="center"><img src="docs/screenshots/4-receive.png" width="230" alt="Receive"><br><sub>Receive</sub></td><td align="center"><img src="docs/screenshots/5-history.png" width="230" alt="History"><br><sub>History</sub></td><td align="center"><img src="docs/screenshots/6-confirm-send.png" width="230" alt="The signer's CONFIRM SEND"><br><sub>The signer's CONFIRM SEND</sub></td></tr>
<tr><td align="center"><img src="docs/screenshots/7-setup.png" width="230" alt="SETUP"><br><sub>SETUP</sub></td><td align="center"><img src="docs/screenshots/8-coin-invaders.png" width="230" alt="COIN INVADERS (game PIN)"><br><sub>COIN INVADERS (game PIN)</sub></td><td align="center"><img src="docs/screenshots/9-title-3d-red-cyan.png" width="230" alt="The title in 3D (red-cyan glasses)"><br><sub>The title in 3D (red-cyan glasses)</sub></td></tr>
</table>

## What's different on a 3DS

**Two screens.** The app is on the **top screen**, filling it. SETUP ›
APPEARANCE › SCREEN (< > changes it) picks how: **FILL** the whole
screen (the default), **FIT** (same shape as the Cardputer, thin bars above
and below) or **SHARP** (pixel for pixel, framed). Scaling is by area, so
pixels stay crisp and even. The
bottom (touch) screen helps:

- **The keyboard**, always once you're past the title: the whole bottom
  screen, big keys for the stylus (or the buttons). Dimmed when there's
  nothing to type; it lights up when you are.
- **QR codes, big.** Whenever the top shows a QR (RECEIVE, the watch-only
  export, a signed PSBT's animated BBQr, the outbox), the bottom shows the
  same code as large as it fits. Phones and Sparrow's webcam read that one.
- **The camera's live picture** while scanning, to aim with.
- The title scene on the title screen.

Menus are worked with the buttons (the top screen isn't a touch screen).

**3D.** With the 3D slider up, the top screen has depth: the sky and the
stars are behind the screen (further at the top, nearer at the hills), the
menus, numbers and words sit exactly on the screen so they're sharp to
read, and on the title the INSERT COIN logo floats out with the coin in
front of it. In **COIN INVADERS** space is far back, the invaders' back
rows are behind the screen and they come closer as they descend; the
shields, your ship and its shots are in front, and explosions pop out.
**SENT!** throws a burst of coins out of the screen. Slider down (or a
2DS): flat. QR codes and the camera stay on the flat bottom screen, so 3D
never gets in the way of scanning.

**The camera.** The outer camera reads QR codes (quirc, in the app):

- **SEND › SCAN A QR**: whatever it is, the sensible thing. A payment
  request (`bitcoin:` with amount and label) goes straight to the amount; a
  PSBT, as one QR, animated **BBQr** or animated **UR** (Sparrow, Nunchuk,
  BlueWallet, Keystone...), goes to CONFIRM SEND, and once signed it's shown
  back as an animated BBQr to scan into the wallet that made it; a signed
  transaction is broadcast (Online mode).
- **NEW PAYMENT**: R on the address field scans it.
- **RESTORE › SCAN SEEDQR**: SeedSigner's Standard SeedQR. **BACKUP ›
  SEEDQR BACKUP** shows yours (after your PIN), with the Cardputer's red
  5x5 guide lines for copying onto a SeedQR card, and big on the bottom
  screen to scan straight into another device.
- **SETUP › NETWORK › server**: R scans your node's connection QR.
- **New seeds mix in camera noise**: a few raw frames are hashed (sensor
  noise, even with the lens covered) and added to the seed recipe under the
  Cardputer's "camera" label. It only ever adds randomness: the 3DS's own
  hardware RNG is always in, and your dice, coins, cards or button mashing
  still go on top.

Parts can be scanned in any order and missed frames come round again; UR's
fountain-coded frames fill gaps too.

**The vault is tied to the console.** A wallet made (or restored) on a
3DS is locked with your PIN *and* a secret only that 3DS has: its
movable.sed (read from the console's NAND), its device ID and the config
service's console-unique hash, hashed together. So a copy of the SD card
can't have its PIN guessed on a PC: every guess also needs the console's
secret, and on the console itself the 10-tries wipe applies.

- The wipe deletes only Insert Coin's own files; games, saves and the
  system are never touched, and the console's secret is only ever *read*.
- The vault opens only on the 3DS it was made on. Another 3DS, the Switch
  or the Cardputer says so (ANOTHER 3DS / TIED TO A 3DS) **without counting
  a wrong PIN**. Your seed words restore the wallet anywhere, as always.
- A system format, a new movable.sed or a repaired motherboard would
  change the secret: restore from your words then.
- Vaults copied from the Switch or the Cardputer aren't tied (they still
  open everywhere); restore from your words on the 3DS to get the tie.

**A lighter vault.** Argon2 on a new vault uses 16 MiB in one pass (the
Switch and the Cardputer use 64 MiB, three passes): an old 3DS can't spare
64 MiB next to the app, and three passes made unlocking slow at 268 MHz.
One pass with as much memory as fits is what Argon2's RFC prefers. The
cost is kept in the vault, so vaults made before 0.7.5 unlock at their old
(slower) cost until you restore from your words. A 64 MiB vault copied from
the Switch or Cardputer doesn't fit an old 3DS: the app says so (TOO BIG
HERE) **without counting a wrong PIN**; restore from your words instead.

On a New 3DS, Argon2 also runs on the third core: its four lanes are
shared out, so the result is exactly the same, only sooner (if that core
falls behind, it stops helping). An old 3DS unlocks on one core. Its second
core belongs to the system: borrowing it means raising the app's "CPU time
limit", and while that is high the system's own work on that core, Wi-Fi
above all, crawls. **v0.7.6 to v0.7.10 did that and never lowered it again,
which made Wi-Fi slow everything to a halt and left syncing stuck;
fixed in v0.7.11** (the limit is never touched now).

Also quicker since v0.7.9: the seed's PBKDF2 (about twice as fast), the
wallet's address keys kept in its sealed cache instead of worked out again
at every unlock, and the home screen no longer reads the SD card every frame
(that was the cursor lag there).
SETUP › ABOUT shows how long the last unlock took and on how many cores.

**SETUP › APPEARANCE** also has **BOX COLOR** (CLASSIC, EMERALD, GRAPE,
RUBY, SUNSET, TEAL, ROSE, SLATE, MIDNIGHT, or CUSTOM with red/green/blue
sliders, as on the Cardputer; Sir Signer's screens stay classic blue). The
screens keep the brightness set in the HOME Menu (there's no BRIGHTNESS
setting in the app since v0.7.10: its brightest level was only the
console's own).

## Controls

| Cardputer | 3DS |
|---|---|
| F Z X C (move) | d-pad, or the circle pad up/down |
| OK | A |
| DEL (back) | B |
| HOME | START (on the title: leave the app) |
| L (lock, on home) | Y |
| W (wallets, on home) | X |
| N / L / V (receive: new, label, verify) | X / Y / SELECT |
| TAB (amount: units; address: scan; words: first match) | R |
| refresh (home, Online) | SELECT |
| keyboard: symbols | L |
| keyboard: cursor left / right | circle pad left / right (New 3DS: ZL / ZR too) |
| COIN INVADERS: Z / C move, OK fire, hold HOME | d-pad move, A or R fire, hold START |

Typing: the keyboard on the bottom screen, by stylus or buttons (d-pad
picks a key, A types it; B delete, Y space, X shift, L symbols, START OK).

## Install

Either way, a 3DS with custom firmware (Luma3DS). Its files live in
`/3ds/InsertCoin/` on the SD card (the vault, settings, `psbt/` for PSBT
files) whichever you use, so you can switch between them, update or
remove the app without touching the wallet.

**On the HOME Menu (.cia):** install `InsertCoin-3ds-vX.cia` with FBI: copy
it to the SD card, or in FBI choose Remote Install › Scan QR Code and scan a
QR of the release file's link. A new version installs over the old one.

**From the Homebrew Launcher (.3dsx):** copy `InsertCoin.3dsx` to `/3ds/`
(or `/3ds/InsertCoin/`) and open it from the Homebrew Launcher.

For sound: `/3ds/dspfirm.cdc` (made by the **DSP1** homebrew, once).
Without it everything works, silently.

Run it from the Homebrew Launcher started as an application (the usual
way with Luma3DS), not from an applet: applets get much less memory.

## Honest notes

Everything in the Switch edition's notes holds here too (one program, not
separate processes; a copied SD card is protected by Argon2 alone; a hot
wallet on a games console). On top of that:

- **Tying the vault to the console raises the bar; it isn't a secure
  chip.** Someone with the SD card *and* your friend code (or a Mii QR)
  can work out movable.sed with a GPU in hours (the "seedminer" method
  people use to mod consoles); the device ID isn't on the card and still
  has to be guessed with every PIN. Someone with the console and modding
  know-how can read all of it. A longer PIN, or a passphrase asked at every
  unlock, protects against both.
- **16 MiB, one pass of Argon2 is weaker than 64 MiB, three passes**
  against anyone who gets that far.
- **2.4 GHz Wi-Fi with WEP/WPA2 only**, and TLS on a 268 MHz ARM11 is slow:
  the first sync takes a while. Vault mode with QR codes (Sparrow on a
  computer makes the payment, the 3DS signs it by camera) is the 3DS's best
  use.
- **Rosalina (Luma's menu) can take screenshots**, and the app can't stop
  it. The app blanks both screens when you press HOME or close the lid, so
  the HOME menu's picture of the app is empty.
- The 3DS's clock is whatever it's set to: phone 2FA needs it right.
- Camera frames never leave the app; quirc only sees pixels, and what it
  reads goes through the same checks as the Cardputer's scanner.

## Build

Needs devkitPro (devkitARM, libctru, 3dstools); the CIA also needs
makerom and bannertool. The code both editions share is the `engine/`
submodule ([Insert-Coin-Modern](https://github.com/Revolution81/Insert-Coin-Modern)):

    git clone --recursive https://github.com/Revolution81/Insert-Coin-3DS
    cd Insert-Coin-3DS
    make            # build/InsertCoin.3dsx
    make cia        # build/InsertCoin.cia

GitHub Actions builds both on every push (makerom and bannertool built from
their sources). Actions › build › Run workflow with a version typed in (or
a `v*` tag) makes a **draft** release with the .3dsx and the .cia.

## Test

The simulator (`make sim3ds`: the 3DS layout on the PC, with a camera that
plays pictures) and the tests live in the shared core: see its README.
`tests/test_3ds.py` (255 checks) runs the Switch edition's play-through on
the 3DS layout, then the 3DS's own: the screens, the bottom screen's QR read
back with zxing, the 3D (each eye's picture), seeds with camera noise,
PSBTs as animated BBQr and UR scanned and signed, SeedQR, the too-big vault,
the console tie and the unlock's cores. `tests/on3ds.py` runs the online,
guards and sound suites on the 3DS layout; `tests/test_scan.py` checks the
QR reader against the Cardputer's.

## Layout

```
src/plat_3ds.c  the 3DS (libctru): both screens, buttons, touch, PS RNG,
                camera (CAMU), motion, battery, ndsp sound, soc sockets,
                console key, the unlock's helper core (New 3DS)
icon48.png      the HOME Menu / Homebrew Launcher icon
cia/            the CIA's settings (InsertCoin.rsf: title ID, services),
                banner (the title screen) and jingle (the title fanfare)
tools/jingle.c  writes cia/jingle.wav from the app's own sound code
engine/         the shared core (submodule): wallet, screens, vault, the
                second screen, camera, 3D, tests
```

## Licence

Part of Insert Coin: the same licence as the Cardputer app (PolyForm Strict
1.0.0 with its extra permissions). Fonts: SIL Open Font License 1.1.
Third-party libraries keep their own licences (in `engine/third_party/`).

## Donate

Insert Coin is free and made by one person. If it's useful to you, a
donation helps pay for the work, test devices and an outside security audit.
Bitcoin only, on-chain:

<p>
  <img src="docs/donate.svg" width="160" alt="QR code of the donation address">
</p>

```
bc1qca69hxsnkwtqn7j9wmjeyg5tutwx38rdwfzx8k
```
