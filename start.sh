#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
BUILT_DIR="$PROJECT_DIR/dist"
PORT="${PORT:-3000}"
RUNNER_TEMP="${RUNNER_TEMP:-/home/runner/work/_temp}"

cd "$PROJECT_DIR"
/usr/bin/time -p mkdir -p "$BUILT_DIR"

if [[ -f "$PROJECT_DIR/package.json" ]]; then
  if [[ -f "$PROJECT_DIR/package-lock.json" ]]; then
    /usr/bin/time -p npm ci
  else
    /usr/bin/time -p npm install
  fi
  if node -e 'process.exit(require("./package.json").scripts?.build ? 0 : 1)'; then
    /usr/bin/time -p npm run build
  elif [[ ! -f "$BUILT_DIR/index.html" && -f "$PROJECT_DIR/index.html" ]]; then
    /usr/bin/time -p cp "$PROJECT_DIR/index.html" "$BUILT_DIR/index.html"
  fi
elif [[ -f "$PROJECT_DIR/index.html" ]]; then
  /usr/bin/time -p cp "$PROJECT_DIR/index.html" "$BUILT_DIR/index.html"
  for asset in styles.css app.js assets; do
    if [[ -e "$PROJECT_DIR/$asset" ]]; then
      /usr/bin/time -p cp -R "$PROJECT_DIR/$asset" "$BUILT_DIR/"
    fi
  done
elif [[ ! -f "$BUILT_DIR/index.html" ]]; then
  # Keep a minimal runnable static entry point when a project has no app source yet.
  /usr/bin/time -p tee "$BUILT_DIR/index.html" >/dev/null <<'HTML'
<!doctype html>
<html lang="pt-BR"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Relicário — Arquivo da Mata</title>
<style>
*{box-sizing:border-box}body{margin:0;min-height:100vh;background:radial-gradient(ellipse at 50% 0,#34412e,#111812 65%);color:#e8e1c8;font:14px Georgia,serif}header,main{max-width:1000px;margin:auto;padding:24px}header{display:flex;justify-content:space-between;align-items:center;border-bottom:1px solid #ffffff20;color:#d9c58f;letter-spacing:2px;font:700 12px Arial,sans-serif}header small{display:block;color:#879078;font-size:9px;margin-top:5px}.seal{font-size:23px}main{padding-top:48px}label{color:#aaa98b;letter-spacing:2px;font:10px Arial,sans-serif}h1{font-size:clamp(34px,6vw,58px);font-weight:normal;margin:14px 0 8px}h1 em{color:#a7ad7a}p{color:#a9ab94;line-height:1.6}.board{margin-top:32px;padding:20px;background:repeating-linear-gradient(3deg,#493522 0 8px,#513e29 9px 13px,#3d3021 15px 19px);border:1px solid #a68b52;box-shadow:0 20px 50px #0008}.board-head{display:flex;justify-content:space-between;align-items:center;border-bottom:1px solid #c8a66555;padding:5px 5px 18px}.board h2{font-size:19px;font-weight:normal;margin:0}.board-head span{font:10px Arial,sans-serif;color:#d1bd86}.grid{display:grid;grid-template-columns:repeat(4,1fr);gap:14px;padding-top:18px}.card{position:relative;padding:9px;background:linear-gradient(145deg,#333629,#1d241d);border:1px solid #b7a16b;box-shadow:inset 0 0 0 3px #1a1b15,0 6px 12px #100c08;min-width:0}.card:before,.card:after{content:'';position:absolute;top:5px;width:6px;height:6px;border-radius:50%;background:#c9ae69;box-shadow:0 1px 3px #000}.card:before{left:5px}.card:after{right:5px}.art{height:150px;display:grid;place-items:center;position:relative;overflow:hidden;background:radial-gradient(ellipse at 50% 75%,#758052,#26352b 55%,#111819);border:1px solid #817c51;font-size:63px;text-shadow:0 8px 8px #000}.art:after{content:'✦  ✦  ✦';position:absolute;bottom:9px;left:8px;font-size:10px;color:#d5c486;letter-spacing:8px}.card h3{margin:12px 0 4px;font-size:15px}.card small{color:#a4a58c;font:10px Arial,sans-serif}.rank{position:absolute;z-index:1;right:13px;top:12px;color:#dec574;font:9px Arial,sans-serif;letter-spacing:1px}.stats{border-top:1px solid #93835266;margin-top:10px;padding-top:8px;display:flex;justify-content:space-between;color:#b8b396;font:9px Arial,sans-serif}.stats b{color:#e5d39a}.empty{height:235px;display:grid;place-content:center;text-align:center;border:1px dashed #aa945d88;color:#d1c7a8}.empty strong{font-size:24px;color:#c5b273;margin-bottom:8px}.empty small{color:#93947a;font:10px/1.6 Arial,sans-serif}@media(max-width:680px){header,main{padding-left:16px;padding-right:16px}main{padding-top:30px}.board{padding:12px}.grid{grid-template-columns:repeat(2,minmax(0,1fr));gap:10px}.art{height:130px}.empty{height:217px}.board-head{align-items:flex-start;gap:12px;flex-direction:column}}
</style></head><body><header><span><span class="seal">✳</span> &nbsp; RELICÁRIO<small>COLEÇÃO DA MATA</small></span><span>ARQUIVO DE CAMPO · 07 / 24</span></header><main><label>✦ &nbsp; CARTAS ENCONTRADAS</label><h1>O chamado da <em>mata</em></h1><p>Relíquias forjadas em lenda. Cada carta, um fragmento de algo que ainda respira sob as raízes.</p><section class="board"><div class="board-head"><h2>Marcas da floresta</h2><span>06 / 12 ESPAÇOS OCUPADOS</span></div><div class="grid"><article class="card"><span class="rank">★ LENDÁRIA</span><div class="art">♆</div><h3>Cervo de Cinzas</h3><small>Espírito · Fogo antigo</small><div class="stats"><span>ATAQUE <b>08</b></span><span>VIGOR <b>06</b></span></div></article><article class="card"><span class="rank">◆ RARA</span><div class="art">🐺</div><h3>Lobo de Musgo</h3><small>Predador · Matilha</small><div class="stats"><span>ATAQUE <b>06</b></span><span>VIGOR <b>05</b></span></div></article><article class="card"><span class="rank">◇ INCOMUM</span><div class="art">🗿</div><h3>Ídolo da Raiz</h3><small>Relíquia · Ancestral</small><div class="stats"><span>GUARDA <b>04</b></span><span>ÂNIMA <b>07</b></span></div></article><article class="card"><span class="rank">◆ RARA</span><div class="art">🦅</div><h3>Corvo de Breu</h3><small>Presságio · Sombra</small><div class="stats"><span>ATAQUE <b>05</b></span><span>VIGOR <b>04</b></span></div></article><article class="card"><span class="rank">● COMUM</span><div class="art">🪓</div><h3>Machado do Ermitão</h3><small>Arma · Ferro bruto</small><div class="stats"><span>ATAQUE <b>07</b></span><span>PESO <b>03</b></span></div></article><article class="card"><span class="rank">★ LENDÁRIA</span><div class="art">✧</div><h3>Sussurro das Raízes</h3><small>Ritual · Seiva viva</small><div class="stats"><span>CUSTO <b>03</b></span><span>ALCANCE <b>∞</b></span></div></article><div class="empty"><strong>＋</strong><small>ESPAÇO VAZIO<br>Uma nova história aguarda ser encontrada.</small></div><div class="empty"><strong>＋</strong><small>ESPAÇO VAZIO<br>Uma nova história aguarda ser encontrada.</small></div></div></section></main></body></html>
HTML
fi

[[ -s "$BUILT_DIR/index.html" ]] || { echo "No built index.html found in $BUILT_DIR" >&2; exit 1; }
metadata_dir="$RUNNER_TEMP/omgithub-web"
/usr/bin/time -p mkdir -p "$metadata_dir"
/usr/bin/time -p node -e 'const fs=require("node:fs"); const p=process.argv[1]; const d=process.argv[2]; fs.writeFileSync(p,JSON.stringify({project:process.cwd(),directory:d})+"\n")' "$metadata_dir/deployment-output.json" "$BUILT_DIR"
cd "$BUILT_DIR"
exec /usr/bin/time -p python3 -m http.server "$PORT" --bind 0.0.0.0
