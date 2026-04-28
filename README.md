# Skill-SIN-Video-Demo

<a name="readme-top"></a>

> OpenCode Skill: Automatische 30s Video-Demos von Agent-Produkten

<p align="center">
  <img src="https://img.shields.io/badge/OpenSIN--AI-Skill-7B3FE4?style=for-the-badge&logo=github&logoColor=white" alt="OpenSIN-AI Skill" />
</p>

## What this is

`/video-demo` erstellt automatisch professionelle 30-Sekunden-Video-Demos von OpenSIN-AI Agenten und Features. Von der Script-Erstellung über Terminal-Recording bis zur Social-Media-optimierten Post-Production — alles in einem Skill.

## Quick Start

```bash
# In OpenCode
/video-demo --product coder-SIN-Qwen --duration 30s

# Oder: Manuell
asciinema rec demo.cast
# Führe Demo-Befehle aus
# Ctrl+D zum Beenden
./scripts/render-demo.sh demo.cast
```

## Use Cases

| Produkt | Demo-Typ | Dauer |
|:---|:---|:---|
| coder-SIN-Qwen | Terminal Relay | 30s |
| Simone-MCP | Code Navigation | 45s |
| Team-SIN-Stripe | Payment Flow | 60s |
| OpenSIN-Bridge | Extension Show | 30s |

## Structure

```
Skill-SIN-Video-Demo/
├── SKILL.md              # Skill Instructions
├── scripts/
│   ├── record-demo.sh    # Recording Script
│   ├── render-demo.sh    # Video Rendering
│   └── optimize-for-social.sh  # Social Media Format
├── templates/
│   ├── script-30s.txt    # 30s Script Template
│   └── end-card.png      # End-Card Template
└── README.md
```

## Dependencies

- `ffmpeg` — Video rendering
- `asciinema` — Terminal recording
- `macOS` — Screen capture (QuickTime / screencapture)

```bash
brew install ffmpeg asciinema
```

---

<p align="center">
  <a href="https://opensin.ai">
    <img src="https://img.shields.io/badge/🤖_Powered_by-OpenSIN--AI-7B3FE4?style=for-the-badge&logo=github&logoColor=white" alt="Powered by OpenSIN-AI" />
  </a>
</p>
