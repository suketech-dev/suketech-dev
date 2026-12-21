#!/usr/bin/env bash
set -euo pipefail

cd "$HOME/suketech-dev"

mkdir -p assets

cat > README.md <<'EOF'
<div align="center">
  <img src="assets/banner.svg" alt="SUKE_TECH — Local-first software, minimal by design" width="100%">
  <br>
  <p>
    <strong>Building small, capable tools that stay close to the machine.</strong><br>
    Local-first apps · AI coding workspaces · Self-hosted utilities · Mobile PWAs
  </p>
  <p>
    <a href="https://github.com/suketech-dev"><img src="https://img.shields.io/badge/GitHub-suketech--dev-111111?style=flat-square&logo=github&logoColor=white" alt="GitHub"></a>
    <a href="mailto:poppy.nanoi@gmail.com"><img src="https://img.shields.io/badge/Email-Contact-111111?style=flat-square&logo=gmail&logoColor=white" alt="Email"></a>
    <img src="https://img.shields.io/badge/Location-Thailand-111111?style=flat-square" alt="Location: Thailand">
  </p>
</div>

---

## `whoami`

I'm **SUKE_TECH** (`@suketech-dev`), an independent builder focused on lightweight, local-first software.

I care about:
- **Local-first by default** — useful offline, with data under your control.
- **Zero bloat** — minimal dependencies, fast startup, straightforward deployment.
- **Practical AI workflows** — focused coding workspaces and multi-agent tools.
- **Self-hosting** — small utilities that run on infrastructure you own.
- **Mobile-ready** — PWAs that feel at home on a phone.

## `featured projects`

<table>
  <tr>
    <td width="50%" valign="top">
      <h3><a href="https://github.com/suketech-dev/agentcode-studio">agentcode-studio</a></h3>
      <p>Local-first AI coding workspace.</p>
      <sub>React 19 · FastAPI · SQLite · Gemini</sub>
    </td>
    <td width="50%" valign="top">
      <h3><a href="https://github.com/suketech-dev/ai-agent-team">ai-agent-team</a></h3>
      <p>Vibe Coding Studio v2 — multi-agent coding system.</p>
      <sub>TypeScript · Vite · Gemini</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3><a href="https://github.com/suketech-dev/litecode">litecode</a></h3>
      <p>Minimal, zero-dependency local Web IDE.</p>
      <sub>Single-file HTML · Python standard library</sub>
    </td>
    <td width="50%" valign="top">
      <h3><a href="https://github.com/suketech-dev/server-manager">server-manager</a></h3>
      <p>Alpine Server Studio — a compact Alpine Linux admin console.</p>
      <sub>Python stdlib · SQLite WAL · OpenRC · Caddy</sub>
    </td>
  </tr>
  <tr>
    <td colspan="2" valign="top">
      <h3><a href="https://github.com/suketech-dev/Tamagotchi">Tamagotchi</a></h3>
      <p>Tamagotchi Pocket Console — offline-friendly mobile PWA.</p>
      <sub>Capacitor 8 · PWA · Tailwind CSS · Offline Service Worker · Instant OTA</sub>
    </td>
  </tr>
</table>

## `stack`

<p>
  <img src="https://img.shields.io/badge/TypeScript-111111?style=flat-square&logo=typescript&logoColor=3178C6" alt="TypeScript">
  <img src="https://img.shields.io/badge/React-111111?style=flat-square&logo=react&logoColor=61DAFB" alt="React">
  <img src="https://img.shields.io/badge/Next.js-111111?style=flat-square&logo=nextdotjs&logoColor=white" alt="Next.js">
  <img src="https://img.shields.io/badge/Python-111111?style=flat-square&logo=python&logoColor=3776AB" alt="Python">
  <img src="https://img.shields.io/badge/FastAPI-111111?style=flat-square&logo=fastapi&logoColor=009688" alt="FastAPI">
  <img src="https://img.shields.io/badge/HTML5-111111?style=flat-square&logo=html5&logoColor=E34F26" alt="HTML5">
  <img src="https://img.shields.io/badge/CSS3-111111?style=flat-square&logo=css&logoColor=1572B6" alt="CSS3">
  <img src="https://img.shields.io/badge/Tailwind_CSS-111111?style=flat-square&logo=tailwindcss&logoColor=06B6D4" alt="Tailwind CSS">
  <img src="https://img.shields.io/badge/SQLite-111111?style=flat-square&logo=sqlite&logoColor=003B57" alt="SQLite">
  <img src="https://img.shields.io/badge/PostgreSQL-111111?style=flat-square&logo=postgresql&logoColor=4169E1" alt="PostgreSQL">
  <img src="https://img.shields.io/badge/Capacitor-111111?style=flat-square&logo=capacitor&logoColor=53B9FF" alt="Capacitor">
  <img src="https://img.shields.io/badge/Alpine_Linux-111111?style=flat-square&logo=alpinelinux&logoColor=0D597F" alt="Alpine Linux">
  <img src="https://img.shields.io/badge/Caddy-111111?style=flat-square&logo=caddy&logoColor=1F88C0" alt="Caddy">
  <img src="https://img.shields.io/badge/Git-111111?style=flat-square&logo=git&logoColor=F05032" alt="Git">
  <img src="https://img.shields.io/badge/GitHub_Actions-111111?style=flat-square&logo=githubactions&logoColor=2088FF" alt="GitHub Actions">
</p>

## `github stats`

<div align="center">
  <img src="https://github-readme-stats.vercel.app/api?username=suketech-dev&show_icons=true&hide_border=true&bg_color=00000000&title_color=FFFFFF&text_color=AAAAAA&icon_color=FFFFFF&rank_icon=github" height="165" alt="GitHub stats">
  <img src="https://github-readme-stats.vercel.app/api/top-langs/?username=suketech-dev&layout=compact&hide_border=true&bg_color=00000000&title_color=FFFFFF&text_color=AAAAAA" height="165" alt="Top languages">
  <br>
  <img src="https://streak-stats.demolab.com?user=suketech-dev&hide_border=true&background=00000000&ring=FFFFFF&fire=FFFFFF&currStreakLabel=FFFFFF&sideLabels=AAAAAA&dates=777777" alt="GitHub streak">
</div>

---

<div align="center">
  <sub>Designed with restraint. Built to be useful. · Thailand</sub>
</div>
EOF

cat > assets/banner.svg <<'EOF'
<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="360" viewBox="0 0 1200 360" role="img" aria-labelledby="title desc">
  <title id="title">SUKE_TECH</title>
  <desc id="desc">Minimal monochrome developer banner with geometric grid, terminal motif, and local-first software tagline.</desc>
  <defs>
    <pattern id="grid" width="40" height="40" patternUnits="userSpaceOnUse">
      <path d="M40 0H0V40" fill="none" stroke="#252525" stroke-width="1"/>
    </pattern>
    <linearGradient id="fade" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#111111"/>
      <stop offset="1" stop-color="#050505"/>
    </linearGradient>
  </defs>
  <rect width="1200" height="360" fill="url(#fade)"/>
  <rect width="1200" height="360" fill="url(#grid)" opacity=".75"/>
  <path d="M0 286H1200" stroke="#3A3A3A" stroke-width="1"/>
  <path d="M850 0V360M890 0V360M930 0V360M970 0V360M1010 0V360M1050 0V360M1090 0V360M1130 0V360M1170 0V360" stroke="#242424" stroke-width="1"/>
  <rect x="76" y="72" width="54" height="4" fill="#FFFFFF"/>
  <text x="76" y="164" fill="#FFFFFF" font-family="Arial, Helvetica, sans-serif" font-size="72" font-weight="700" letter-spacing="-3">SUKE_TECH</text>
  <text x="80" y="211" fill="#D0D0D0" font-family="Arial, Helvetica, sans-serif" font-size="22" letter-spacing="2">LOCAL-FIRST SOFTWARE / MINIMAL BY DESIGN</text>
  <text x="80" y="255" fill="#A3A3A3" font-family="Arial, Helvetica, sans-serif" font-size="16">AI coding workspaces · Self-hosted utilities · Mobile PWAs</text>
  <g transform="translate(955 104)" fill="none" stroke="#FFFFFF" stroke-width="3">
    <rect x="0" y="0" width="150" height="126" rx="8" stroke="#666666"/>
    <path d="M0 30H150" stroke="#555555"/>
    <circle cx="18" cy="15" r="3" fill="#FFFFFF" stroke="none"/>
    <circle cx="32" cy="15" r="3" fill="#888888" stroke="none"/>
    <circle cx="46" cy="15" r="3" fill="#555555" stroke="none"/>
    <path d="M28 59L43 72L28 85M54 85H84" stroke-linecap="square"/>
    <path d="M105 52V97" stroke="#555555"/>
  </g>
  <text x="80" y="326" fill="#777777" font-family="Arial, Helvetica, sans-serif" font-size="12" letter-spacing="2">THAILAND  ·  GITHUB.COM/SUKETECH-DEV</text>
  <text x="1120" y="326" fill="#777777" font-family="Arial, Helvetica, sans-serif" font-size="12" text-anchor="end">01 / BUILD</text>
</svg>
EOF

cat > assets/mark.svg <<'EOF'
<svg xmlns="http://www.w3.org/2000/svg" width="240" height="240" viewBox="0 0 240 240" role="img" aria-labelledby="t">
  <title id="t">SUKE_TECH monogram mark</title>
  <rect x="8" y="8" width="224" height="224" rx="28" fill="#080808" stroke="#555555" stroke-width="2"/>
  <path d="M52 68H188M52 120H188M52 172H188" stroke="#333333" stroke-width="2"/>
  <path d="M76 82H164L100 120H164L76 158" fill="none" stroke="#FFFFFF" stroke-width="12" stroke-linecap="square" stroke-linejoin="miter"/>
</svg>
EOF

cat > .gitignore <<'EOF'
.DS_Store
EOF

# Confirm this is the profile repository before pushing.
if [ "$(basename "$(git rev-parse --show-toplevel)")" != "suketech-dev" ]; then
  echo "ERROR: This is not the suketech-dev repository."
  exit 1
fi

git add README.md assets/banner.svg assets/mark.svg .gitignore
git commit -m "Add Vercel-inspired GitHub profile README"
git push origin main
