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

for (const [file, language, active] of [["index.html", "en", "EN"], ["cs.html", "cs", "CZ"]]) {
  const html = fs.readFileSync(path.join(root, file), "utf8");
  assert.match(html, new RegExp(`<html lang="${language}">`));
  assert.match(html, /<script src="\/language\.js"><\/script>/);
  assert.match(html, /href="\/\?lang=en"/);
  assert.match(html, /href="\/cs\?lang=cs"/);
  assert.match(html, new RegExp(`aria-current="page">${active}<`));
}
console.log("Language selection checks passed.");
