import json, os, sys, textwrap, urllib.request
from html import escape
from fontTools.ttLib import TTFont
from fontTools.pens.svgPathPen import SVGPathPen

USER = 'suketech-dev'
REPOS = ['agentcode-studio', 'ai-agent-team', 'litecode', 'server-manager', 'Tamagotchi']
FONT = TTFont('node_modules/@fontsource/geist-mono/files/geist-mono-latin-400-normal.woff2')
GLYPHS, CMAP, EM = FONT.getGlyphSet(), FONT.getBestCmap(), FONT['head'].unitsPerEm

def api(path):
    req = urllib.request.Request('https://api.github.com' + path)
    if os.getenv('GITHUB_TOKEN'):
        req.add_header('Authorization', 'Bearer ' + os.environ['GITHUB_TOKEN'])
    with urllib.request.urlopen(req, timeout=30) as r:
        return json.load(r)

def text(s, size, x, y, fill):
    if any(ord(c) not in CMAP for c in s):  # Thai, emoji: use system font
        return f'<text x="{x}" y="{y}" font-family="monospace" font-size="{size}" fill="{fill}">{escape(s)}</text>'
    k, out = size / EM, ''
    for c in s:
        g = GLYPHS[CMAP[ord(c)]]
        pen = SVGPathPen(GLYPHS)
        g.draw(pen)
        out += f'<path transform="translate({x:.1f} {y}) scale({k:.4f} {-k:.4f})" d="{pen.getCommands()}"/>'
        x += g.width * k
    return f'<g fill="{fill}">{out}</g>'

def save(name, h, body):
    open(name, 'w', encoding='utf-8').write(
        f'<svg xmlns="http://www.w3.org/2000/svg" width="480" height="{h}" viewBox="0 0 480 {h}">'
        f'<rect x=".5" y=".5" width="479" height="{h-1}" rx="10" fill="#0a0a0a" stroke="#333"/>{body}</svg>')

def card(r):
    body = text('~/' + r['name'], 20, 24, 40, '#ededed')
    lines = textwrap.wrap(r['description'] or 'No description yet', 50, max_lines=2, placeholder=' ...')
    for i, line in enumerate(lines):
        body += text(line, 14, 24, 72 + i * 22, '#a1a1a1')
    meta = f"{r['language'] or '-'}   stars {r['stargazers_count']}   forks {r['forks_count']}"
    body += '<circle cx="28" cy="125" r="4" fill="#ededed"/>' + text(meta, 13, 40, 130, '#888')
    save(f"card-{r['name']}.svg", 150, body)

def languages(total):
    top = sorted(total.items(), key=lambda i: -i[1])[:6]
    size = sum(v for _, v in top) or 1
    shades = ['#ffffff', '#cccccc', '#999999', '#777777', '#555555', '#3d3d3d']
    body, x = text('Most Used Languages', 18, 24, 38, '#ededed'), 24
    for i, (name, v) in enumerate(top):
        w, c = 432 * v / size, shades[i]
        body += f'<rect x="{x:.1f}" y="56" width="{w:.1f}" height="8" fill="{c}"/>'
        x += w
        lx, ly = 24 + (i % 2) * 224, 94 + (i // 2) * 26
        body += f'<circle cx="{lx+4}" cy="{ly-4}" r="4" fill="{c}"/>' + text(f'{name} {100*v/size:.1f}%', 13, lx + 16, ly, '#a1a1a1')
    save('languages.svg', 168, body)

def main():
    repos, page = [], 1
    while True:
        batch = api(f'/users/{USER}/repos?per_page=100&page={page}')
        repos += batch
        if len(batch) < 100:
            break
        page += 1
    total = {}
    for r in repos:
        if not r['fork']:
            for k, v in api(f"/repos/{USER}/{r['name']}/languages").items():
                total[k] = total.get(k, 0) + v
    for r in repos:
        if r['name'] in REPOS:
            card(r)
    languages(total)

if __name__ == '__main__':
    main()
