# sc-listener

A small macOS background script that watches your clipboard. When you copy a SoundCloud link, it downloads the track with [scdl](https://github.com/scdl-org/scdl).

## How it works

- Checks the clipboard every second.
- If the text contains `soundcloud.com`, it runs `scdl --original-art -l <link>` in `~/Downloads`.
- After the download, it clears the clipboard so the same link is not downloaded twice.
- Other copied text is logged as ignored (cut to 60 characters).
- All output goes to `~/Downloads/sc_listener.log`.

## Requirements

- macOS (uses `pbpaste` and `pbcopy`)
- zsh or bash
- Python 3 and `pip`
- `scdl`

## Install

1. Install scdl:

   ```sh
   pip install scdl
   ```

2. Clone the repo:

   ```sh
   git clone git@github.com:ivandjuka77/sc-listener.git ~/sc-listener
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

## Usage

| Command | What it does |
| --- | --- |
| `sc-start` | Starts the listener in the background |
| `sc-stop` | Stops the listener |
| `sc-log` | Follows the log live (press `Ctrl+C` to exit) |

1. Run `sc-start`.
2. Copy a SoundCloud link in your browser.
3. Within a second, the track downloads to `~/Downloads`.
4. Run `sc-log` to watch progress, or `sc-stop` when done.

## Notes

- The listener stops when you close the terminal window it was started from or restart your Mac. Run `sc-start` again.
- Run `sc-start` only once. Starting it twice runs two listeners.
- Downloads are only for content you have the right to download.
- To change the download folder, edit `TARGET_DIR` at the top of `sc-listener.sh`.
