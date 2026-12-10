# PS4 HelloWorld PKG with Download Tool

A minimal OpenOrbis homebrew app that prints "Hello from my first PS 4 pkg!" to the debug console and then exits.  
Includes a **URL download mode** so you can fetch a file (e.g., an XISO or any payload) from the internet, save it to a user‑chosen path, and optionally keep or delete the downloaded file.

## Features

- Prints a line to the PS 4 debug output.
- **URL mode** – enter a HTTP/HTTPS link; the app downloads the file, saves it, and lets you keep or delete it.
- **Local mode** – run without a URL; just prints the message.
- On‑screen UI (`ui=1`) to configure URL, output path, keep/delete, and verify.
- Phone setup page (`web=1`) to configure from a browser.
- GitHub Actions workflow that builds a GoldHEN‑signed `.pkg` automatically.

## Quick Start

1. **Install the `.pkg`** on a GoldHEN‑enabled PS 4 (see *Install* below).
2. Launch the app – the on‑screen menu appears (press X to configure).
3. Choose **URL** and enter a download link, or choose **Local** to skip downloading.
4. Set **Output folder** where the file should be saved.
5. Set **Keep** (`1` = keep the downloaded file, `0` = delete after extraction).
6. Optionally set **Verify** (`1` = check file count/bytes before deleting).
7. Start extraction – the file is saved to the PS 4 storage.

## Configuration

Create or edit `/data/ps4-hello-pkg/hello.conf` on the PS 4 (the app will create it on first launch if missing). Example:

```ini
# Download URL (leave blank for local mode)
url=http://example.com/somefile.xiso

# Local XISO path (used when url= is empty)
file=/data/ps4-hello-pkg/game.xiso

# Output folder for the downloaded/extracted content
out=/data/ps4-hello-pkg/out

# Keep the downloaded file after processing? (1=keep, 0=delete)
keep=1

# Verify file count/bytes before deleting (only when keep=0)
verify=1

# Show on‑screen menu? (1=yes, 0=headless)
ui=1

# Start the phone setup page on port 8080? (1=yes, 0=no)
web=0

# Auto‑scan common folders for XISO files? (1=yes, 0=no)
auto=0

# Preset path (e.g., preset=bo1 sets out=/data/01cedric/bo1/game)
# preset=
```

## URL Mode

- Set `url=` to any direct download link (e.g., a `.xiso`, `.zip`, or any file).
- The app downloads the file to `file=` (or to a temporary location if `file=` is empty).
- After download, you are asked whether to **keep** or **delete** the file.
- The extracted contents (or the file itself) end up in `out=`.

If you only want the downloaded file itself (not its contents), set `out=` to a folder and the file will be placed there.

## Phone Setup Page

1. Set `web=1` in the config or pass the flag at launch.
2. Launch the app – it logs a URL like `http://192.168.1.80:8080/`.
3. Open that link on your phone/computer browser.
4. Use the web form to set the URL, output path, keep/delete, etc.
5. Submit – the PS 4 saves the config and starts the download/extraction.

The web page waits up to 10 minutes for a connection. After a successful save, `web=` is automatically reset to `0`.

## Install

1. The GitHub Actions workflow (`.github/workflows/build-pkg.yml`) produces a signed `HelloWorld.pkg`.
2. Download the artifact from the **Actions** tab.
3. Copy the `.pkg` to a FAT‑formatted USB stick (`usb0/HelloWorld.pkg`).
4. On the PS 4, open **GoldHEN Package Installer** and install the package.
5. Launch **HelloWorld** from the PS 4 home screen.

## Build From Source (optional)

If you want to compile yourself:

```bash
# Clone the repo
git clone https://github.com/maroomaroo284-beep/ps4-hello-pkg-main.git
cd ps4-hello-pkg-main

# Install OpenOrbis SDK (the workflow does this automatically, but you can do it manually)
export OO_PS4_TOOLCHAIN=/path/to/OpenOrbis/PS4Toolchain
make   # or use CMake as described in CMakeLists.txt
```

The resulting `HelloWorld.pkg` will be in the repo root.

## Credits

- OpenOrbis community SDK
- GoldHEN pkg_tool for signing
- GitHub Actions for CI

## License

MIT (free to use/modify, retain this notice).