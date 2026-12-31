#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_DIR"
PORT="${PORT:-3000}"
OPENCODE_WEB_DIR="${OPENCODE_WEB_DIR:-${RUNNER_TEMP:-/tmp}/omgithub-web}"
DIST_DIR="$PROJECT_DIR/dist"

[[ "$PORT" =~ ^[0-9]+$ ]] || { echo 'PORT must be numeric.' >&2; exit 1; }
/usr/bin/time -p mkdir -p "$DIST_DIR" "$OPENCODE_WEB_DIR"

# This project has no package dependencies: the static build is the self-contained page below.
/usr/bin/time -p cat > "$DIST_DIR/index.html" <<'HTML'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta name="theme-color" content="#17120e">
<title></title>
<style>
:root { color-scheme: dark; --ink:#100d0a; --wood:#49301f; --edge:#795336; --iron:#302822; }
* { box-sizing:border-box; }
html,body { margin:0; width:100%; min-height:100%; background:#15110e; }
body {
  min-height:100svh; display:grid; place-items:center; overflow:hidden;
  background:
    radial-gradient(ellipse at 50% 48%, rgba(116,76,45,.18), transparent 68%),
    repeating-linear-gradient(3deg, rgba(20,13,9,.10) 0 2px, transparent 2px 9px),
    linear-gradient(112deg,#17120f,#292019 48%,#17120f);
}
.rack {
  width:min(100vw, 1440px); height:min(100svh, 960px); padding:clamp(12px,2.4vw,36px);
  display:grid; grid-template-columns:repeat(4,minmax(0,1fr)); grid-template-rows:repeat(3,minmax(0,1fr));
  gap:clamp(8px,1.35vw,20px); position:relative;
  background:
    repeating-linear-gradient(92deg,transparent 0 34px,rgba(8,6,5,.11) 35px,transparent 38px 75px),
    repeating-linear-gradient(0deg,rgba(155,102,58,.045) 0 1px,transparent 1px 5px),
    linear-gradient(100deg,#241811,#3b281b 24%,#2d1f16 52%,#402b1d 79%,#241811);
  border:clamp(8px,1.25vw,18px) ridge #523923;
  box-shadow:inset 0 0 0 2px #140f0b,inset 0 0 38px #0e0b09,0 24px 70px #000b;
}
.rack::before,.rack::after { content:""; pointer-events:none; position:absolute; inset:5px; border:1px solid rgba(184,137,86,.18); }
.rack::after { inset:10px; border-color:rgba(15,10,7,.6); }
.slot {
  min-width:0; min-height:0; position:relative; overflow:hidden;
  border:clamp(4px,.75vw,10px) ridge #5a402a;
  background:
    linear-gradient(137deg,transparent 0 46%,rgba(182,46,34,.15) 47%,transparent 48% 100%),
    repeating-linear-gradient(178deg,rgba(180,126,76,.045) 0 1px,transparent 1px 7px),
    radial-gradient(ellipse at 50% 42%,#211914,#100e0c 78%);
  box-shadow:inset 0 0 0 2px #120e0b,inset 0 10px 24px #000c,0 2px 5px #090706;
}
.slot::before {
  content:""; position:absolute; inset:7%; border:1px solid rgba(149,108,68,.49);
  background:
    linear-gradient(154deg,transparent 0 31%,rgba(154,48,35,.12) 31.3% 31.8%,transparent 32.2%),
    linear-gradient(21deg,transparent 0 67%,rgba(154,48,35,.10) 67.3% 67.8%,transparent 68.2%),
    repeating-linear-gradient(1deg,rgba(153,105,66,.055) 0 1px,transparent 1px 8px),
    linear-gradient(145deg,#241c16,#171310 52%,#211912);
  box-shadow:inset 0 0 20px #000b,0 0 0 2px rgba(11,8,6,.78);
}
.slot::after {
  content:""; position:absolute; inset:0; pointer-events:none; opacity:.72;
  background:
    radial-gradient(circle at 9px 9px,#ab8555 0 1px,#17120d 2px,transparent 4px),
    radial-gradient(circle at calc(100% - 9px) 9px,#ab8555 0 1px,#17120d 2px,transparent 4px),
    radial-gradient(circle at 9px calc(100% - 9px),#ab8555 0 1px,#17120d 2px,transparent 4px),
    radial-gradient(circle at calc(100% - 9px) calc(100% - 9px),#ab8555 0 1px,#17120d 2px,transparent 4px);
}
@media (max-width:520px) {
  .rack { width:100vw; height:100svh; padding:12px; gap:7px; border-width:8px; }
  .slot { border-width:5px; }
  .slot::before { inset:6%; }
}
@media (max-height:520px) and (orientation:landscape) {
  .rack { padding:9px 16px; gap:8px; }
}
</style>
</head>
<body>
<main class="rack" aria-label="Twelve empty card slots">
<div class="slot"></div><div class="slot"></div><div class="slot"></div><div class="slot"></div>
<div class="slot"></div><div class="slot"></div><div class="slot"></div><div class="slot"></div>
<div class="slot"></div><div class="slot"></div><div class="slot"></div><div class="slot"></div>
</main>
</body>
</html>
HTML

/usr/bin/time -p node -e 'const fs=require("node:fs");fs.writeFileSync(process.argv[3]+"/deployment-output.json",JSON.stringify({project:process.argv[1],directory:process.argv[2]}))' "$PROJECT_DIR" "$DIST_DIR" "$OPENCODE_WEB_DIR"

# Python's standard-library server is the only runtime dependency and stays in the foreground.
exec /usr/bin/time -p python3 -m http.server "$PORT" --bind 0.0.0.0 --directory "$DIST_DIR"
