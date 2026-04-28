# /video-demo Skill

## Trigger
`/video-demo` — Erstellt automatisch eine professionelle 30s Video-Demo eines Agenten oder Features.

**Keywords:** "video demo", "demo video", "screen recording", "produktvideo", "walkthrough", "aufnehmen", "recording", "showcase"

## Objective
Jedes OpenSIN-AI Produkt braucht eine kurze, eindrucksvolle Video-Demo. Dieser Skill automatisiert den gesamten Prozess: Terminal-Session aufzeichnen, Screenshots machen, Voiceover generieren, und das finale Video für Social Media optimieren.

## Workflow

### Phase 1: Preparation
1. **Script schreiben** (30s = ca. 80 Wörter)
   - Hook: 5s (Problem oder Ergebnis)
   - Show: 15s (Produkt in Aktion)
   - CTA: 10s (Klarer nächster Schritt)
2. **Terminal vorbereiten**
   - Prompt zuschneiden (nicht zu lang)
   - Fenster-Größe optimieren: 120×40
   - Theme: Dark (Hintergrund nicht ablenkend)

### Phase 2: Recording
```bash
# Option A: script command (BUILT-IN on macOS/Linux — ALWAYS available)
script -q demo-session.log
# Run demo commands...
# Ctrl+D to stop
# Then view: cat demo-session.log

# Option B: asciinema (brew install asciinema)
asciinema rec demo.cast --overwrite

# Option C: macOS QuickTime screen capture (full control)
osascript -e 'tell application "QuickTime Player"
  activate
  tell document "New Screen Recording" to start
  delay 30
  tell document "New Screen Recording" to stop
end tell'

# Option D: ffmpeg avfoundation (direct screen capture, no GUI needed)
ffmpeg -f avfoundation -i "3:0" -t 30 -c:v libx264 demo.mov
# Note: Device "3" = screen, "0" = microphone. Check with: ffmpeg -f avfoundation -list_devices true -i ""
```

**⚠️ Known Issues & Solutions:**
- `screencapture -x -R` nimmt NUR auf was auf dem Bildschirm sichtbar ist. Terminal-Fenster muss positioned sein.
- `--dry-run` Output kann extrem lang werden bei akkumulierten Konversations-Kontext. Lösung: `--demo` Mode implementieren oder Kontext vorher trimmen.
- asciinema ist NICHT vorinstalliert. Primär `script` command nutzen (built-in).
- **✅ BEST APPROACH**: Python Pillow für Frame-Generierung (reliable, scriptable, keine GUI-Abhängigkeit). 900 Frames bei 30fps ergeben 30s Video.

### Phase 3: Post-Production
```bash
# Mit ffmpeg: Trimmen, Voiceover hinzufügen, Format optimieren
ffmpeg -i demo.mov -t 30 -c:v libx264 -preset fast -crf 28 demo_30s.mp4

# Für Social Media: 9:16 Format (TikTok, Reels, Shorts)
ffmpeg -i demo.mp4 -vf "crop=ih*9/16:ih,scale=1080:1920" -c:v libx264 demo_reel.mp4
```

### Phase 4: Distribution
- OpenSIN-AI YouTube Kanal
- Twitter/X (2:20 Minuten max)
- LinkedIn (native Upload)
- TikTok / Instagram Reels (9:16 Format)
- Im Repository als GitHub Release Asset

## Templates

### Video Script Template (30s)
```
[0-5s]    Problem-Hook: "Qwen 3.6 Max kostet $200/Monat über API. Das ist zu viel."
[5-20s]   Solution: Terminal zeigen, Prompt senden, Antwort kommt zurück
[20-25s]  Feature: "Kein API-Key. Browser-Automation. Self-Healing."
[25-30s]  CTA: "github.com/OpenSIN-Browser-Use-Agents/coder-SIN-Qwen"
```

### Terminal Setup
```bash
export TERM=xterm-256color
export CLICOLOR=1
# Clean terminal
clear
# Show version
node ./index.js --version
# Show help
node ./index.js --help
# Run actual demo
node ./index.js "Was sind die 3 stärksten Features dieses Projekts?"
```

## Quality Gates
- [ ] Script ist exakt 30s (getestet mit Stoppuhr)
- [ ] Terminal-Fenster ist clean (keine persönlichen Daten)
- [ ] Antwort vom Produkt ist lesbar und relevant
- [ ] Audio (falls Voiceover): klar, kein Hintergrundrauschen
- [ ] Video-End-Card mit GitHub URL und OpenSIN-AI Logo
- [ ] Dateigröße < 50MB für GitHub Upload
- [ ] Format: MP4 (H.264), 1080p, 30fps
- [ ] **NEU**: `--dry-run` vorher testen — Output darf nicht riesig sein (max 50 Zeilen)
- [ ] **NEU**: Terminal-Fenster auf 120×40 positionieren VOR Recording
- [ ] **NEU**: Dependency-Check vor Recording ausführen

## Dependencies
```bash
# macOS (primär: built-in tools)
# - script (built-in) — Terminal recording
# - screencapture (built-in) — Screenshots
# - QuickTime (built-in) — Screen recording

# Optional: Install for better output
brew install ffmpeg asciinema
```

### Dependency Pre-Check
```bash
echo "=== Checking recording tools ==="
which script && echo "✅ script (terminal recording)"
which ffmpeg && echo "✅ ffmpeg (video processing)" || echo "⚠️  ffmpeg missing - brew install ffmpeg"
which asciinema && echo "✅ asciinema" || echo "⚠️  asciinema missing - brew install asciinema"
python3 -c "from PIL import Image; print('Pillow OK')" 2>/dev/null && echo "✅ Pillow (frame generation)" || echo "⚠️  Pillow missing - pip3 install Pillow"
```

### Python Pillow Frame Generation (Recommended)
```python
# Generate 900 frames (30s @ 30fps) with terminal aesthetic
from PIL import Image, ImageDraw, ImageFont
for i in range(900):
    t = i / 30  # seconds
    img = Image.new("RGB", (1280, 720), (18, 18, 18))  # dark bg
    draw = ImageDraw.Draw(img)
    # Scene logic: title → features → CTA
    # ... draw text with fade-in effects ...
    img.save(f"frames/frame_{i:04d}.png")
# Compile: ffmpeg -framerate 30 -i frames/frame_%04d.png -c:v libx264 demo.mp4
```

## Output
```
demo/
├── demo_30s.mp4       # Finales Video (16:9)
├── demo_reel.mp4      # Social Media Format (9:16)
├── demo_silent.mp4    # Ohne Voiceover (für Text-Overlays)
├── script.txt         # Das verwendete Skript
└── assets/            # Screenshots + Thumbnails
```

## Integration
Dieser Skill wird von folgenden Workflows getriggert:
- `/visual-repo` → schlägt Video-Demo vor
- Jeder Release-Tag → automatisch Demo erstellen
- `Marketing-Issue` → Demo als Deliverable
