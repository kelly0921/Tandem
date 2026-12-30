#!/usr/bin/env bash
# Credential-free check. Uses only local files and a loopback server.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

echo "== JavaScript syntax"
for file in tandem/*.js; do
  node --check "$file"
  echo "ok $file"
done

echo "== Local references and serving"
node - <<'JS'
const fs = require("node:fs");
const http = require("node:http");
const path = require("node:path");

const root = process.cwd();
const pages = ["index.html", ...fs.readdirSync("tandem").filter((f) => f.endsWith(".html")).map((f) => `tandem/${f}`)];
const targets = new Set(["/", "/tandem/", ...pages.map((p) => `/${p}`)]);
const sources = [...pages, "tandem/styles.css"];

for (const source of sources) {
  const text = fs.readFileSync(source, "utf8");
  const pattern = source.endsWith(".css") ? /url\(\s*["']?([^"')]+)/g : /\b(?:src|href)=["']([^"']+)["']/g;
  for (const [, ref] of text.matchAll(pattern)) {
    if (/^(?:[a-z][a-z0-9+.-]*:|\/\/|#)/i.test(ref)) continue;
    targets.add(new URL(ref, `http://localhost/${source}`).pathname);
  }
}

const server = http.createServer((req, res) => {
  let file = path.join(root, decodeURIComponent(new URL(req.url, "http://localhost").pathname));
  if (file !== root && !file.startsWith(root + path.sep)) return res.writeHead(403).end();
  if (fs.existsSync(file) && fs.statSync(file).isDirectory()) file = path.join(file, "index.html");
  // Cloudflare Pages serves page.html at /page.
  if (!fs.existsSync(file) && fs.existsSync(`${file}.html`)) file += ".html";
  if (!fs.existsSync(file)) return res.writeHead(404).end();
  res.writeHead(200).end(fs.readFileSync(file));
});

server.listen(0, "127.0.0.1", async () => {
  const base = `http://127.0.0.1:${server.address().port}`;
  let failed = 0;
  for (const target of targets) {
    const res = await fetch(base + target);
    const size = (await res.arrayBuffer()).byteLength;
    if (res.status !== 200 || size === 0) {
      failed += 1;
      console.error(`FAIL ${res.status} ${target}`);
    }
  }
  console.log(`${targets.size - failed} of ${targets.size} local URLs served`);
  server.close();
  server.closeAllConnections();
  process.exitCode = failed ? 1 : 0;
});
JS

# main has no package.json. Branches that do have one run their own tests.
if [ -f package.json ]; then
  echo "== npm test"
  npm test
else
  echo "== No package.json, so there is no test suite to run"
fi
echo "Checks passed."
