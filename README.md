# sc-listener

A small background script that watches your clipboard. When you copy a SoundCloud link, it downloads the track with [scdl](https://github.com/scdl-org/scdl).

Versions: macOS (`sc-listener.sh`) and Windows (`windows/sc-listener.ps1`).

## How it works

- Checks the clipboard every second.
- If the text contains `soundcloud.com`, it runs `scdl --original-art -l <link>` in your Downloads folder.
- After the download, it clears the clipboard so the same link is not downloaded twice.
- Other copied text is logged as ignored (cut to 60 characters).
- All output goes to `sc_listener.log` in your Downloads folder.

## Commands

| Command | What it does |
| --- | --- |
| `sc-start` | Starts the listener in the background |
| `sc-stop` | Stops the listener |
| `sc-log` | Follows the log live (press `Ctrl+C` to exit) |

## Install on macOS

Requirements: macOS, zsh or bash, Python 3 with `pip`.

1. Install scdl:

   ```sh
   pip install scdl
   ```

2. Clone the repo:

   ```sh
   git clone https://github.com/ivandjuka77/sc-listener.git ~/sc-listener
   chmod +x ~/sc-listener/sc-listener.sh
   ```

3. Add these aliases to `~/.zshrc`:

   ```sh
   alias sc-start="~/sc-listener/sc-listener.sh & echo 'SoundCloud listener turned ON. Logging to ~/Downloads/sc_listener.log'"
   alias sc-stop="pkill -f sc-listener.sh && echo 'SoundCloud listener turned OFF.'"
   alias sc-log="tail -f ~/Downloads/sc_listener.log"
   ```

4. Reload your shell:

   ```sh
   source ~/.zshrc
   ```

## Install on Windows

Requirements: Windows 10 or 11, Windows PowerShell 5.1 (built in), Python 3 with `pip`, Git.

1. Install scdl:

   ```powershell
   pip install scdl
   ```

   Check that `scdl --help` works in a new PowerShell window. If not, add Python's `Scripts` folder to your `PATH`.

2. Clone the repo:

   ```powershell
   git clone https://github.com/ivandjuka77/sc-listener.git $HOME\sc-listener
   ```

3. Load the commands from your PowerShell profile:

   ```powershell
   if (-not (Test-Path $PROFILE)) { New-Item -ItemType File -Path $PROFILE -Force | Out-Null }
   Add-Content $PROFILE '. "$HOME\sc-listener\windows\sc-commands.ps1"'
   ```

4. If PowerShell blocks the profile with a script error, allow local scripts once:

   ```powershell
   Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
   ```

5. Open a new PowerShell window.

## Usage

1. Run `sc-start`.
2. Copy a SoundCloud link in your browser.
3. Within a second, the track downloads to your Downloads folder.
4. Run `sc-log` to watch progress, or `sc-stop` when done.

## Notes

- The listener stops when you restart your computer. On macOS it also stops when you close the terminal it was started from. Run `sc-start` again.
- On macOS, run `sc-start` only once. Starting it twice runs two listeners. The Windows `sc-start` refuses to start a second one.
- Downloads are only for content you have the right to download.
- To change the download folder, edit `TARGET_DIR` (macOS) or `$TargetDir` (Windows) at the top of the script.
- The Windows version has not been tested on a real Windows machine yet. Please open an issue if something fails.
