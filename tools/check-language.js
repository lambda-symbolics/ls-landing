// Run with: node tools/check-language.js
const assert = require("node:assert/strict");
const fs = require("node:fs");
const path = require("node:path");
const vm = require("node:vm");

const root = path.join(__dirname, "..");
const script = fs.readFileSync(path.join(root, "language.js"), "utf8");

function visit(url, languages, storage, blocked = false) {
  const parsed = new URL(url, "https://example.test");
  let redirect = null;
  const localStorage = {
    getItem(key) {
      if (blocked) throw new Error("Storage unavailable");
      return storage[key] || null;
    },
    setItem(key, value) {
      if (blocked) throw new Error("Storage unavailable");
      storage[key] = value;
    },
  };
  vm.runInNewContext(script, {
    URLSearchParams,
    navigator: { languages, language: languages[0] },
    localStorage,
    location: {
      pathname: parsed.pathname,
      search: parsed.search,
      hash: parsed.hash,
      replace: (target) => { redirect = target; },
    },
  });
  return redirect;
}

assert.equal(visit("/", ["cs-CZ", "en-US"], {}), "/cs");
assert.equal(visit("/", ["en-US", "cs-CZ"], {}), null);
assert.equal(visit("/", ["de-DE", "cs"], {}), "/cs");
assert.equal(visit("/", ["de-DE"], {}), null);
assert.equal(visit("/?campaign=1#teaching", ["cs"], {}), "/cs?campaign=1#teaching");

const storage = {};
assert.equal(visit("/?lang=en", ["cs"], storage), null);
assert.equal(storage["ls-language"], "en");
assert.equal(visit("/", ["cs"], storage), null);
assert.equal(visit("/cs?lang=cs", ["en"], storage), null);
assert.equal(storage["ls-language"], "cs");
assert.equal(visit("/", ["en"], storage), "/cs");
assert.equal(visit("/cs", ["en"], {}), null);
assert.equal(visit("/?lang=en", ["cs"], {}, true), null);
assert.equal(visit("/", ["cs"], {}, true), "/cs");
assert.equal(visit("/cclsh?foo=bar#install", ["cs"], {}), "/cs/cclsh?foo=bar#install");
assert.equal(visit("/blog/index.html", ["cs"], {}), "/cs/blog");
assert.equal(visit("/blog/symbolic-ai-for-fun-and-profit", ["cs"], {}), "/cs/blog/symbolic-ai-for-fun-and-profit");
assert.equal(visit("/autolith/docs", ["cs"], {}), null);
assert.equal(visit("/cs/cclsh", ["en"], {}), null);
assert.equal(visit("/cclsh?lang=en", ["cs"], {}, true), null);

const pages = [
  ["/", "index.html", "cs/index.html"],
  ...["cclsh", "waytemp", "orfeus", "world-peace", "libraries", "rust-course", "lisp-repair", "lukas"]
    .map(name => [`/${name}`, `${name}.html`, `cs/${name}.html`]),
  ["/blog", "blog/index.html", "cs/blog/index.html"],
  ...["symbolic-ai-for-fun-and-profit", "symbolic-reasoning-in-contemporary-practice"]
    .map(name => [`/blog/${name}`, `blog/${name}.html`, `cs/blog/${name}.html`]),
];

for (const [route, english, czech] of pages) {
  const csRoute = route === "/" ? "/cs" : `/cs${route}`;
  for (const [file, language, active] of [[english, "en", "EN"], [czech, "cs", "CZ"]]) {
    const html = fs.readFileSync(path.join(root, file), "utf8");
    assert.ok(html.includes(`<html lang="${language}">`), file);
    assert.ok(html.includes('<script src="/language.js?v=2"></script>'), file);
    assert.ok(html.includes(`href="${route}?lang=en"`), file);
    assert.ok(html.includes(`href="${csRoute}?lang=cs"`), file);
    assert.ok(html.includes(`aria-current="page">${active}<`), file);
    assert.ok(html.includes(`hreflang="cs" href="https://lambda-symbolics.com${csRoute}"`), file);
  }
  assert.equal(visit(route, ["cs-CZ"], {}), csRoute, route);
  assert.equal(visit(route, ["en"], {}), null, route);
}
console.log("Language selection checks passed.");
