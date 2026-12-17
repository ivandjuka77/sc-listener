#!/bin/bash

# Configuration
TARGET_DIR="$HOME/Downloads"
LOG_FILE="$TARGET_DIR/sc_listener.log"

# Create log file if it doesn't exist
touch "$LOG_FILE"

echo "[$(date '+%Y-%m-%d %H:%M:%S')] === SoundCloud Listener Process Started ===" >> "$LOG_FILE"

while true; do
    CLIP=$(pbpaste)
    
    # Check if the clipboard is not empty and has changed since the last check
    if [[ -n "$CLIP" && "$CLIP" != "$LAST_CLIP" ]]; then
        LAST_CLIP="$CLIP"
        TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
        
        # Regex check for SoundCloud links
        if [[ "$CLIP" =~ soundcloud\.com ]]; then
            echo "[$TIMESTAMP] MATCH: SoundCloud URL copied -> $CLIP" >> "$LOG_FILE"
            echo "[$TIMESTAMP] STATUS: Launching scdl..." >> "$LOG_FILE"
            
            # Subshell execution sending both standard output and errors to our log
            (cd "$TARGET_DIR" && scdl --original-art -l "$CLIP") >> "$LOG_FILE" 2>&1
            
            # Check exit code of the scdl execution
            if [ $? -eq 0 ]; then
                echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS: Track downloaded successfully." >> "$LOG_FILE"
            else
                echo "[$(date '+%Y-%m-%d %H:%M:%S')] ERROR: scdl encountered an error. Check details above." >> "$LOG_FILE"
            fi
            
            # Clear clipboard to prevent a repetitive process spike
            echo -n "" | pbcopy
            LAST_CLIP=""
        else
            # Logs non-SoundCloud links for monitoring, truncated to 60 chars to keep logs clean
            TRUNCATED_CLIP=$(echo "$CLIP" | cut -c 1-60)
            echo "[$TIMESTAMP] IGNORE: Non-SoundCloud content copied -> \"$TRUNCATED_CLIP...\"" >> "$LOG_FILE"
        fi
    fi
    sleep 1
done