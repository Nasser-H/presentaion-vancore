# Vancore demo-projects site (local)

Run: `powershell -File start_site.ps1`, then open http://localhost:8765/ .
Teammates on the same network: `powershell -File start_site_lan.ps1` (prints the address).
Works offline: fonts are in `shared/fonts/` (`get_fonts.py` re-downloads them).
Static HTML/CSS/JS, no build step. Egyptian Arabic, RTL. Audience: Vancore internal team.

## Layout
| path | what | owner |
|---|---|---|
| `index.html` | landing page: all 5 projects, pick or hop | parent session |
| `shared/switcher.js` | project list + floating prev / all / next bar (keys `[` `]` `H`) | parent session |
| `aspro/` | Aspro Cliffs Resort (Cyprus, sea cliff) | parent session |
| `canyon/` | Shaq Galala (Egypt, desert gorge) | canyon session |
| `island/` | Sambuk Island (Saudi Arabia, island + bridge) | island session |
| `terraces/` | Marsa Daraj (Egypt, terraced village) | terraces session |
| `caves/` | Marès Grotto Suites (Spain, cliff caves) | caves session |

## Contract for each project page
- One page: `<slug>/index.html`; its own CSS/JS inline or in `<slug>/`. Never edit another folder or `shared/`.
- Images copied into `<slug>/assets/` (1600 px JPG, no 4K PNGs). `<slug>/assets/hero.jpg` = the landing card image.
- Last line of `<body>`: `<script src="../shared/switcher.js" data-project="<slug>" defer></script>`.
- Keep ~110 px free at the bottom of the last screen (the switcher bar sits there).
- Relative paths only; works when served from this folder. Google Fonts by link, with system fallbacks.
- Same design system as the project's deck (colours, fonts); one signature interaction of its own.
- Content from the project's deck: why the country, the site (aerial + height profile), heritage,
  nature, concepts (big, full-screen viewer with the team questions), roadmap, storyboard, TL;DR.
- Label everywhere: fictional demo project; AI concept images for inspiration only.
