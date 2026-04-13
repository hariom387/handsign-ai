# 🖐️ HandSign AI — Real-Time Hand Gesture Recognition

[![Live Demo](https://img.shields.io/badge/Live%20Demo-GitHub%20Pages-00e5ff?style=for-the-badge&logo=github)](https://hariom387.github.io/handsign-ai)
[![MediaPipe](https://img.shields.io/badge/MediaPipe-Hands-b44fff?style=for-the-badge)](https://mediapipe.dev)
[![License](https://img.shields.io/badge/License-MIT-39ff14?style=for-the-badge)](LICENSE)

> A single-page, production-ready hand gesture recognition web app powered by **MediaPipe Hands** and your device webcam — no backend, no install, just open and go.

![HandSign AI Preview](https://raw.githubusercontent.com/hariom387/handsign-ai/main/preview.png)

---

## ✨ Features

| Feature | Description |
|---|---|
| 🎯 **Real-time detection** | 21-keypoint hand landmark tracking at 30+ FPS |
| 🖐️ **7 gestures** | Peace ✌️, Thumbs Up 👍, Thumbs Down 👎, Fist ✊, Open Hand 🖐️, Pointing ☝️, Call Me 🤙 |
| 🔄 **Two-hand support** | Detects and labels both hands simultaneously |
| 📊 **Confidence indicator** | SVG ring + progress bar showing detection confidence |
| 🕐 **Gesture history** | Last 5 detected gestures with timestamps |
| 🎮 **RPS Mini-game** | Rock Paper Scissors vs AI — hold gesture 1s to play |
| 🔊 **Sound effects** | Web Audio API tones for each gesture |
| 📸 **Screenshot** | Capture webcam + overlay as PNG |
| ↔️ **Mirror toggle** | Flip the webcam feed |
| 🌙 **Dark glassmorphism UI** | Neon cyan/purple accents, animated background |

---

## 🚀 Live Demo

👉 **[https://hariom387.github.io/handsign-ai](https://hariom387.github.io/handsign-ai)**

---

## 🛠️ Tech Stack

- **Vanilla HTML / CSS / JavaScript** — zero dependencies, zero build step
- **[MediaPipe Hands](https://google.github.io/mediapipe/solutions/hands)** — hand landmark detection via CDN
- **Web Audio API** — synthesised sound effects
- **Canvas API** — real-time landmark overlay rendering

---

## ⌨️ Keyboard Shortcuts

| Key | Action |
|---|---|
| `M` | Toggle mirror / flip |
| `S` | Toggle sound on/off |
| `P` | Take & save screenshot |

---

## 📁 Project Structure

```
handsign-ai/
└── index.html      # Entire app — self-contained single file
└── README.md
└── .gitignore
```

---

## 🧠 Gesture Recognition Logic

Gestures are inferred purely from **landmark geometry** — no ML model fine-tuning:

- **Finger extended** = tip landmark is above (lower Y) the PIP joint
- **Thumb extended** = tip distance from index MCP > threshold
- **Hand upright** = wrist Y > middle MCP Y (used for Thumbs Up vs Down)

---

## 🔧 Run Locally

No build step needed — just serve the file:

```bash
# Clone
git clone https://github.com/hariom387/handsign-ai.git
cd handsign-ai

# Serve (any static server works)
npx serve .
# or
python -m http.server 3000
```

Then open **http://localhost:3000** and allow camera access.

> ⚠️ Must be served over HTTP/HTTPS — `file://` protocol blocks camera access.

---

## 📜 License

MIT © [hariom387](https://github.com/hariom387)
