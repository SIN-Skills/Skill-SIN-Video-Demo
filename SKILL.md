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
# Option A: asciinema (Terminal-only, leichtgewichtig)
asciinema rec demo.cast --overwrite

# Option B: macOS screen capture (Terminal + Browser)
screencapture -v -C -k -T 30 demo.mov

# Option C: QuickTime (macOS, volle Kontrolle)
osascript -e 'tell application "QuickTime Player"
  activate
  tell document "New Screen Recording" to start
  delay 30
  tell document "New Screen Recording" to stop
end tell'
```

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
- [ ] Antwort von Qwen ist lesbar und relevant
- [ ] Audio (falls Voiceover): klar, kein Hintergrundrauschen
- [ ] Video-End-Card mit GitHub URL und OpenSIN-AI Logo
- [ ] Dateigröße < 50MB für GitHub Upload
- [ ] Format: MP4 (H.264), 1080p, 30fps

## Dependencies
```bash
# macOS
brew install ffmpeg asciinema

# Oder: Node.js screen capture
npm install -g terminalizer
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
