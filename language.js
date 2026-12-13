/* A manual selection takes precedence over the browser's preferred languages. */
(() => {
  const key = "ls-language";
  const selected = new URLSearchParams(location.search).get("lang");
  const supported = (language) => /^(cs|en)(-|$)/i.test(language || "");
  const code = (language) => language.slice(0, 2).toLowerCase();
  let saved;

  try {
    if (selected === "cs" || selected === "en") {
      localStorage.setItem(key, selected);
      saved = selected;
    } else {
      saved = localStorage.getItem(key);
    }
  } catch (_) {
    // Links still work when storage is disabled.
  }

  const pages = new Set([
    "/", "/cclsh", "/waytemp", "/orfeus", "/world-peace", "/libraries",
    "/rust-course", "/lisp-repair", "/lukas", "/blog",
    "/blog/symbolic-ai-for-fun-and-profit",
    "/blog/symbolic-reasoning-in-contemporary-practice",
  ]);
  const path = location.pathname
    .replace(/\/index\.html$/, "")
    .replace(/\.html$/, "")
    .replace(/\/+$/, "") || "/";

  // Explicit Czech URLs remain Czech, even when shared with an English user.
  if (pages.has(path)) {
    const browserLanguage = (navigator.languages || [navigator.language]).find(supported);
    const language = selected === "en" || selected === "cs"
      ? selected
      : saved === "en" || saved === "cs"
        ? saved
        : browserLanguage ? code(browserLanguage) : "en";
    if (language === "cs") {
      location.replace("/cs" + (path === "/" ? "" : path) + location.search + location.hash);
    }
  }
})();
